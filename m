From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-serve: fix module compatibility with unflaked Nix
Date: Wed, 22 Nov 2023 20:59:47 +0000
Message-ID: <269280.rc1402706824@nixpkgs.nixlore.dev>
In-Reply-To: <269280.patch.b2f67d3f4847@nixpkgs.nixlore.dev>
References: <269280@nixpkgs.nixlore.dev> <269280.patch.b2f67d3f4847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269280#discussion_r1402706824
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nix-serve.nix b/nixos/modules/services/networking/nix-serve.nix
> @@ -67,7 +68,9 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    nix.settings.extra-allowed-users = [ "nix-serve" ];
> +    nix.settings = lib.optionalAttrs (isNix24OrGreater config.nix.package) {

```suggestion
    nix.settings = lib.optionalAttrs (lib.versionAtLeast config.nix.package.version "2.4pre") {
```
