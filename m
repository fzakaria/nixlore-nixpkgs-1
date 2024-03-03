From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix: add workaround for https://github.com/NixOS/nix/issues/9487
Date: Sun, 03 Mar 2024 15:47:37 +0000
Message-ID: <278064.rc1510307055@nixpkgs.nixlore.dev>
In-Reply-To: <278064.patch.5b274d5f017b@nixpkgs.nixlore.dev>
References: <278064@nixpkgs.nixlore.dev> <278064.patch.5b274d5f017b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278064#discussion_r1510307055
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix.nix b/nixos/modules/config/nix.nix
> @@ -95,14 +97,19 @@ let
> [...]
>        mkKeyValuePairs = attrs: concatStringsSep "\n" (mapAttrsToList mkKeyValue attrs);
>  
> +      isExtra = key: hasPrefix "extra-" key;
> +
>      in
>      pkgs.writeTextFile {
>        name = "nix.conf";
> +      # workaround for https://github.com/NixOS/nix/issues/9487: extra-* settings

```suggestion
      # workaround for https://github.com/NixOS/nix/issues/9487 extra-* settings
```
GitHub linkifies that wrong 😅
