From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ratchet: init at 0.9.2
Date: Wed, 15 May 2024 14:29:01 +0000
Message-ID: <311799.rc1601757270@nixpkgs.nixlore.dev>
In-Reply-To: <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
References: <311799@nixpkgs.nixlore.dev> <311799.patch.59921e79a26b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311799#discussion_r1601757270
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/ratchet/package.nix b/pkgs/by-name/ra/ratchet/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +buildGoModule rec {
> +  pname = "ratchet";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "sethvargo";
> +    repo = "ratchet";
> +    rev = "d57cc1a53c022d3f87c4820bc6b64384a06c8a07";

Note that because the upstream package uses the variable passed to the linker in https://github.com/NixOS/nixpkgs/blob/7ccaef3c2bdd1ba995941c0d193be922099e5d95/pkgs/by-name/ra/ratchet/package.nix#L30

```
"-X ${package_url}/internal/version.commit=${src.rev}"
```

from here https://github.com/sethvargo/ratchet/blob/d57cc1a53c022d3f87c4820bc6b64384a06c8a07/internal/version/version.go#L28-L39

to construct and include the sha-1 in the stderr output given the `--version` flag, 

```sh
❯ ./ratchet --version >out.log 2>err.log
❯ cat out.log                 

❯ cat err.log        
ratchet 0.9.2 (d57cc1a53c022d3f87c4820bc6b64384a06c8a07, darwin/arm64)
```

the nix package will produce different output for `ratchet --version` relative to the release if we do not hardcode and use the commit sha-1 here or somewhere else. This is in contrast to the more common convention in nixpkgs and used in the original PR to add ratchet to nixpkgs at 0.7.0

https://github.com/NixOS/nixpkgs/blob/70f6c4bb307cfd2b2081ff61f8eca4159cf79817/pkgs/by-name/ra/ratchet/package.nix#L11

It would be possible to use

```
rev = "v${version}"; 
```

as the argument to `fetchFromGitHub` and decouple with a separate hardcoded argument to the linker including the sha-1, but this seems unnecessary even if it does require manually synchronizing the version tag with its commit sha-1. Let me know if there is a better way to maintain consistency with the upstream package while avoiding this repetition.
