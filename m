From: "caffineehacker" <caffineehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vaultwarden: add test for backup script
Date: Wed, 12 Jun 2024 03:25:39 +0000
Message-ID: <292857.rc1635764473@nixpkgs.nixlore.dev>
In-Reply-To: <292857.patch.b4cb66799aa5@nixpkgs.nixlore.dev>
References: <292857@nixpkgs.nixlore.dev> <292857.patch.b4cb66799aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292857#discussion_r1635764473
X-GitHub-Login: caffineehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/vaultwarden.nix b/nixos/tests/vaultwarden.nix
> @@ -184,15 +174,36 @@ let
> [...]
> +          server.succeed("PYTHONUNBUFFERED=1 test-runner | systemd-cat -t test-runner")
> +
> +      with subtest("Run the backup script"):
> +          server.start_job("backup-vaultwarden.service")
> +
> +      with subtest("Check that backup exists"):
> +          server.succeed('[ -d "/var/lib/vaultwarden/backups" ]')
> +          server.succeed('[ -f "/var/lib/vaultwarden/backups/db.sqlite3" ]')

Since attachments is listed as "required" in https://github.com/dani-garcia/vaultwarden/wiki/Backing-up-your-vault and currently backed up by the script we should probably verify it here too. Other than that everything else is "recommended" or "optional" so they aren't critical to test for.
