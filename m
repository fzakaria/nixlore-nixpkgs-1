From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Searxng rework, searxng: 0-unstable-2025-07-08 -> 0-unstable-2025-07-11
Date: Mon, 07 Oct 2024 14:33:34 +0000
Message-ID: <346777.rc1790347724@nixpkgs.nixlore.dev>
In-Reply-To: <346777.patch.11ba4eb03ea6@nixpkgs.nixlore.dev>
References: <346777@nixpkgs.nixlore.dev> <346777.patch.11ba4eb03ea6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346777#discussion_r1790347724
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
> @@ -263,10 +300,15 @@ in
> [...]
> -      users.searx = {
> -        description = "Searx daemon user";
> -        group = "searx";
> -        isSystemUser = true;
> +      users = {
> +        nginx = lib.mkIf cfg.configureNginx {
> +          extraGroups = [ "searx" ];
> +        };

setting `systemd.services.nginx.serviceConfig.SupplementaryGroups = ["searx"];` seems like the better option for this
