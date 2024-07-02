From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] libfprint*: update to 1.94.7
Date: Tue, 02 Jul 2024 12:19:37 +0000
Message-ID: <299624.rc1662415104@nixpkgs.nixlore.dev>
In-Reply-To: <299624.patch.06e9a5ed55a4@nixpkgs.nixlore.dev>
References: <299624@nixpkgs.nixlore.dev> <299624.patch.06e9a5ed55a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299624#discussion_r1662415104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fprintd.nix b/nixos/modules/services/security/fprintd.nix
> @@ -5,7 +5,11 @@ with lib;
>  let
>  
>    cfg = config.services.fprintd;
> -  fprintdPkg = if cfg.tod.enable then pkgs.fprintd-tod else pkgs.fprintd;
> +  fprintdPkg = if cfg.tod.enable
> +    then if lib.hasAttr "needsLibfprint_1_90" cfg.tod.driver

```suggestion
    then if (cfg.tod.driver.needsLibfprint_1_90 or false)
```
that wouldn't have worked if it was set to false
