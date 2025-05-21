From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] omnom: 0.3.0 -> 0.4.0; nixos/omnom: fix module
Date: Wed, 21 May 2025 12:42:10 +0000
Message-ID: <409314.rc2100193811@nixpkgs.nixlore.dev>
In-Reply-To: <409314.patch.c8bc348f3148@nixpkgs.nixlore.dev>
References: <409314@nixpkgs.nixlore.dev> <409314.patch.c8bc348f3148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409314#discussion_r2100193811
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
> @@ -150,23 +160,20 @@ in
>    };
>  
>    config = lib.mkIf cfg.enable {
> +    services.omnom = {
> +      settings.app = {
> +        static_dir = "${cfg.dataDir}/templates";

How about this instead?
```suggestion
        static_dir = "${cfg.package}/share/templates";
```
