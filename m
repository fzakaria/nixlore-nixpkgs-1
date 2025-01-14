From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/rustic: init module
Date: Tue, 14 Jan 2025 22:35:57 +0000
Message-ID: <373042.rc1915702766@nixpkgs.nixlore.dev>
In-Reply-To: <373042.rc1915191695@nixpkgs.nixlore.dev>
References: <373042@nixpkgs.nixlore.dev> <373042.rc1915191695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373042#discussion_r1915702766
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/rustic.nix b/nixos/modules/services/backup/rustic.nix
> @@ -0,0 +1,445 @@
> [...]
> +
> +        Note that imports that cannot be resolved are accepted. This allows
> +        the recommended setup of using an imported file that only root can read
> +        to store the passwords.
> +      '';
> +    };
> +
> +    profiles = lib.mkOption {

The idea is that `profiles` determines the configuration of `rustic`, whereas `backups` defines a specific backup target.

The split allows a user to eg. define a `profile` that's not used for any automated backup, to trigger on-demand backups with `sudo rustic -P my-manual-backup`.

OTOH, having `backups` without `profiles` would likely be pretty useless.
