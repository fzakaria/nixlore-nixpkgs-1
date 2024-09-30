From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add backup & restore scripts
Date: Mon, 30 Sep 2024 16:30:27 +0000
Message-ID: <278704.rc1781435088@nixpkgs.nixlore.dev>
In-Reply-To: <278704.r2338041959@nixpkgs.nixlore.dev>
References: <278704@nixpkgs.nixlore.dev> <278704.r2338041959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278704#discussion_r1781435088
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-backup.nix b/nixos/modules/services/web-apps/nextcloud-backup.nix
> @@ -0,0 +1,199 @@
> [...]
> +    ${cfg.occ}/bin/nextcloud-occ maintenance:mode --off
> +    echo "Nextcloud backup successfully restored."
> +    echo "If the backup was not very recent, it might make sense to run \"nextcloud-occ maintenance:data-fingerprint\"."
> +    echo "See https://docs.nextcloud.com/server/latest/admin_manual/maintenance/restore.html#synchronising-with-clients-after-data-recovery for more information."
> +  '';
> +in
> +{
> +  options.services.nextcloud = {

I must say, I'm not comfortable with having a non-official backup solution in the `services.nextcloud` namespace.

Would it be OK for everyone to move this into `services.nextcloudBackup` or something like this?
I think `mysql`/`postgresql` are good precedents for that.
