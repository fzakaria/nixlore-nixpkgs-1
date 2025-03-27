From: "johnrichardrinehart" <johnrichardrinehart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opkssh: init at 0.3.0
Date: Thu, 27 Mar 2025 03:02:03 +0000
Message-ID: <393448.rc2015460820@nixpkgs.nixlore.dev>
In-Reply-To: <393448.rc2015186794@nixpkgs.nixlore.dev>
References: <393448@nixpkgs.nixlore.dev> <393448.rc2015186794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393448#discussion_r2015460820
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opkssh/package.nix b/pkgs/by-name/op/opkssh/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  vendorHash = "sha256-MK7lEBKMVZv4jbYY2Vf0zYjw7YV+13tB0HkO3tCqzEI=";
> +
> +  meta = {
> +    homepage = "https://github.com/openpubkey/opkssh";
> +    description = "Integrating SSO with SSH - short-lived SSH keys with an OpenID provider";
> +    license = lib.licenses.asl20;
> +    maintainers = [ lib.maintainers.johnrichardrinehart ];
> +    mainProgram = pname;

Okay, I changed it to be hard-coded. There's no way to easily pass a flag into the `buildGoModule` infrastructure to tweak the binary name (they use `go install` not `go build` which doesn't support an `-o <binary_name>` flag). But, I actually think the overriding case (like `.overrideAttrs`) wouldn't be a problem since I'm not doing anything like:
```nix
buildGoModule (finalAttrs: {
   meta.mainProgram = finalAttrs.pname;
})
```
However, it _does_ help the case of someone explicitly changing `pname` in the future which is definitely reason enough.
