From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Remove unused version logic
Date: Sat, 07 Jun 2025 09:11:31 +0000
Message-ID: <413043.rc2133672557@nixpkgs.nixlore.dev>
In-Reply-To: <413043.patch.58003922a8e4@nixpkgs.nixlore.dev>
References: <413043@nixpkgs.nixlore.dev> <413043.patch.58003922a8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413043#discussion_r2133672557
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -1233,9 +1225,6 @@ in
>              serviceConfig.LoadCredential = [
>                "adminpass:${cfg.config.adminpassFile}"
>              ] ++ runtimeSystemdCredentials;
> -            # On Nextcloud ≥ 26, it is not necessary to patch the database files to prevent
> -            # an automatic creation of the database user.
> -            environment.NC_setup_create_db_user = lib.mkIf (nextcloudGreaterOrEqualThan "26") "false";

I think this is still relevant, no?
Not the `mkIf`, but the declaration.

AFAIK it got added to the codebase and kept, you just need a very special (IMHO suboptimal) way of configuring Nextcloud to trigger it which is IIRC not actively tested.
