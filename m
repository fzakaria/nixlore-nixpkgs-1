From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: move postStart into separate unit
Date: Mon, 23 Jun 2025 08:17:08 +0000
Message-ID: <403645.rc2161000330@nixpkgs.nixlore.dev>
In-Reply-To: <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
References: <403645@nixpkgs.nixlore.dev> <403645.patch.9656e1aa9d46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403645#discussion_r2161000330
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
> @@ -42,6 +42,8 @@
>  
>  - The Pocket ID module ([`services.pocket-id`][#opt-services.pocket-id.enable]) and package (`pocket-id`) has been updated to 1.0.0. Some environment variables have been changed or removed, see the [migration guide](https://pocket-id.org/docs/setup/migrate-to-v1/).
>  
> +- The `services.postgresql` module now sets up a systemd unit `postgresql.target`, which other services should depend on instead of `postgresql.service`. Only `postgresql.target` will have ensured users and run the initial setup script. Additionally, it will wait for a read-write connection after a restore from backup, while `postgresql.service` will only wait for a read-only connection during recovery.

Perhaps something along the lines of

> Depending on `postgresql.target` guarantees that postgres is in read-write mode and initial/ensure scripts were executed. Depending on `postgresql.service` only guarantees a read-only connection
