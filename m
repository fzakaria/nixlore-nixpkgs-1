From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgmatic: fix deprecation warning check failed
Date: Sat, 28 Oct 2023 03:24:42 +0000
Message-ID: <262084.rc1375156455@nixpkgs.nixlore.dev>
In-Reply-To: <262084.patch.88bc98a073d1@nixpkgs.nixlore.dev>
References: <262084@nixpkgs.nixlore.dev> <262084.patch.88bc98a073d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262084#discussion_r1375156455
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
> @@ -81,7 +81,7 @@ in
>    config = mkIf cfg.enable {
>  
>      warnings = []
> -      ++ optional (cfg.settings != null && cfg.settings.location != null)
> +      ++ optional (cfg.settings != null && hasAttr "location" cfg.settings)

```suggestion
      ++ optional (cfg.settings != null && cfg.settings ? location)
```
