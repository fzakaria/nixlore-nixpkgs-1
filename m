From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 07:49:31 +0000
Message-ID: <419473.rc2166042303@nixpkgs.nixlore.dev>
In-Reply-To: <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev> <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#discussion_r2166042303
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -64,7 +64,8 @@ let
>    # remove this adaptation when bcachefs implements mounting by filesystem uuid
>    # also, implement automatic waiting for the constituent devices when that happens
>    # bcachefs does not support mounting devices with colons in the path, ergo we don't (see #49671)
> -  firstDevice = fs: lib.head (lib.splitString ":" fs.device);
> +  devices = fs: lib.splitString ":" fs.device;
> +  firstDevice = fs: lib.head (devices fs);

It's worth noting that systemd will break if you use something like `/dev/foo:/dev/bar` because it doesn't try to split it up by `:`. It will wait for the literal device at the path `/dev/foo:/dev/bar` to appear, which obviously will never happen. So trying to split it up here is sort of a fool's errand since it's a use case that won't work.
