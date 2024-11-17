From: "Triton171" <Triton171@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Sun, 17 Nov 2024 11:16:44 +0000
Message-ID: <278704.rc1845412354@nixpkgs.nixlore.dev>
In-Reply-To: <278704.rc1823436212@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.rc1823436212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1845412354
X-GitHub-Login: Triton171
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

I set them to `internal` because their not really meant to be set by the user. These options only exist to expose the scripts to the NixOS config (e.g. to run them in  `services.restic.backups.<name>.backupPrepareCommand`). I removed the `internal` flag and instead explained this in the description.
