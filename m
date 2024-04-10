From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: allow disabling the rest of X11
Date: Wed, 10 Apr 2024 19:01:12 +0000
Message-ID: <303114.rc1559928415@nixpkgs.nixlore.dev>
In-Reply-To: <303114.patch.ab0b45a3a027@nixpkgs.nixlore.dev>
References: <303114@nixpkgs.nixlore.dev> <303114.patch.ab0b45a3a027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303114#discussion_r1559928415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/sddm.nix b/nixos/modules/services/display-managers/sddm.nix
> @@ -66,7 +66,7 @@ let
>        HideShells = "/run/current-system/sw/bin/nologin";
>      };
>  
> -    X11 = {
> +    X11 = optionalAttrs config.services.xserver.enable {

```suggestion
    X11 = optionalAttrs xcfg.enable {
```

I had this change in my testing branch but probably forgot to carry it over to the PR.
