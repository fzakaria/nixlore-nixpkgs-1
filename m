From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stdenv: allow preserving meta fields in derivation
Date: Wed, 23 Jul 2025 11:49:43 +0000
Message-ID: <420575.rc2225312222@nixpkgs.nixlore.dev>
In-Reply-To: <420575.rc2205823493@nixpkgs.nixlore.dev>
References: <420575@nixpkgs.nixlore.dev> <420575.rc2205823493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420575#discussion_r2225312222
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -714,6 +716,15 @@ let
> [...]
> +      preserveMetaFields ? [
> +        "name"
> +        "pname"
> +        "version"
> +        "license"
> +        "vendor"
> +        "cpe"
> +        "mainProgram"

> In other words, tools should take into account the derivation closure, not just the output's closure. By storing the meta info in the derivation closure, we provide it faithfully in its original shape, and we set up our users to consider how to deal with these characteristics, instead of nudging them down the wrong path.

I don't understand the exclusive OR here.    This PR stores the info both in the derivation (all derivation arguments are exposed in the `.drv` after all) as well as in the output. It give you both.

I think having meta information of your *runtime* dependencies can  still be useful. e.g. for a runtime threat scanner to be able to tell you if you're running a vulnerable version of something. Or for a container scanner that scans a nix-built container to match store paths to package databases.  Then afterwards people can always reach for the derivation-level to get the whole accurate build-time view.

> Even using derivations, do all language ecosystems (rust, go, npm, etc.) have a single derivation per-dependency? If not, we would encounter the same issue.

`buildGoModule` and friends should be responsible for customizing the meta hook to output their SBOM information in `nix-support/`.    Go actually already stores dependency information of what it was built with inside the binary. So the meta information is already available.

```
% nix shell nixpkgs#go nixpkgs#caddy
% go version -m $(which caddy)
/nix/store/k369dl06sznpappxj4wr5fmh84x0zpjf-caddy-2.10.0/bin/caddy: go1.24.4
	path	github.com/caddyserver/caddy/v2/cmd/caddy
	mod	github.com/caddyserver/caddy/v2	(devel)	
	dep	cel.dev/expr	v0.19.1	
	dep	dario.cat/mergo	v1.0.1	
	dep	filippo.io/edwards25519	v1.1.0	
	dep	github.com/BurntSushi/toml	v1.4.0	
	dep	github.com/KimMachineGun/automemlimit	v0.7.1	
	dep	github.com/Masterminds/goutils	v1.1.1	
(...)
	build	-buildmode=exe
	build	-compiler=gc
	build	-tags=nobadger,nomysql,nopgx
	build	-trimpath=true
	build	CGO_ENABLED=1
	build	GOARCH=arm64
	build	GOOS=darwin
```

Bombon also has some code that does something similar for rust: https://github.com/nikstur/bombon/blame/main/nix/passthru-vendored.nix

The same we would have to do for statically linked binaries. Ideally the output of the statically built derivation contains meta information on what dependencies ended up being linked into the static binary (though modulo the nix store path. as we don't want references in static outputs I guess?). Similar to how we find propagated build inputs recursively for all our build inputs in `setup.sh`'s `findInputs`, we can also collect meta info recursively of all out build inputs and then write the union of that as a build output. This might over-approximate as maybe not all `buildInputs` are used for linking in the end. But if we want exact info then this needs collaboration with the build tools of said packages to produce these info instead. See e.g. https://ariadne.space/2025/02/08/c-sboms-and-how-pkgconf.html
