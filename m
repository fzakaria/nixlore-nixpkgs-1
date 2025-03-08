From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matter-server: fix permission denied error in 7.0.1
Date: Sat, 08 Mar 2025 13:19:16 +0000
Message-ID: <384651.rc1986080557@nixpkgs.nixlore.dev>
In-Reply-To: <384651.patch.b4f4971b6afa@nixpkgs.nixlore.dev>
References: <384651@nixpkgs.nixlore.dev> <384651.patch.b4f4971b6afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384651#discussion_r1986080557
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -75,15 +75,15 @@ in
> [...]
>          # ephemeral TemporaryFileSystem.
>          StateDirectory = storageDir;
>          # `python-matter-server` writes to /data even when a storage-path is
>          # specified. This bind-mount points /data at the systemd-managed
>          # /var/lib/matter-server, so all files get dropped into the state
>          # directory.
> -        BindPaths = "${storagePath}:/data";
> +        BindPaths = "/var/lib/private/${storageDir}:/data:rbind";

Does systemd offer a % variable for this? I only know %h from the top of my mind which is the home directory
