From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Sat, 25 Nov 2023 09:11:27 +0000
Message-ID: <269551.rc1404813303@nixpkgs.nixlore.dev>
In-Reply-To: <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev> <269551.patch.0863f6d2da0b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#discussion_r1404813303
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
> @@ -0,0 +1,76 @@
> [...]
> +    '';
> +
> +    inherit (pkgs.stdenv.hostPlatform) libDir;
> +    ldsoBasename = last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
> +  in
> +    "L+ /${libDir}/${ldsoBasename} - - - - ${stub-ld}";
> +in {
> +  options.environment.stub-ld = mkOption {

This allows us to add more option in future:

```suggestion
  options.environment.stub-ld.enable = mkOption {
```
