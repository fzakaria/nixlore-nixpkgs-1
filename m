From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Wed, 30 Oct 2024 21:48:35 +0000
Message-ID: <278704.rc1823436212@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2406365186@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2406365186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1823436212
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,196 @@
> [...]
> +in
> +{
> +  options.services.nextcloudBackup = {
> +    backupScript = lib.mkOption {
> +      type = lib.types.package;
> +      default = backupScript;
> +      defaultText = lib.literalMD "generated script";
> +      internal = true;

Why are these internal? As far as I can see their not used anywhere so if they're supposed to be internal and not used by anyone why do they exist? On the contrary I think we should expose them if people want to write backup services, they should be able to access the scripts.
