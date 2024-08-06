From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] userborn: init at 0.1.0
Date: Tue, 06 Aug 2024 15:28:21 +0000
Message-ID: <332719.rc1705739832@nixpkgs.nixlore.dev>
In-Reply-To: <332719.rc1705696660@nixpkgs.nixlore.dev>
References: <332719@nixpkgs.nixlore.dev> <332719.rc1705696660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332719#discussion_r1705739832
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -0,0 +1,156 @@
> [...]
> +
> +      services.userborn = {
> +        wantedBy = [ "sysinit.target" ];
> +        requiredBy = [ "sysinit-reactivation.target" ];
> +        after = [ "systemd-remount-fs.service" "systemd-tmpfiles-setup-dev-early.service" ];
> +        before = [ "systemd-tmpfiles-setup-dev.service" "sysinit.target" "shutdown.target" "sysinit-reactivation.target" ];
> +        conflicts = [ "shutdown.target" ];
> +        restartTriggers = [ userbornConfigJson passwordFilesLocation ];

The only thing it does is that if your config doesn't change, but you switch from mutable to immutable /etc, the service get's restarted.
