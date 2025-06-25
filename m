From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 07:57:46 +0000
Message-ID: <419473.rc2166058569@nixpkgs.nixlore.dev>
In-Reply-To: <419473.rc2166051541@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev> <419473.rc2166051541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#discussion_r2166058569
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -93,19 +94,26 @@ let
> [...]
>        device = firstDevice fs;
> -      deviceUnit = "${utils.escapeSystemdPath device}.device";
> +      mkDeviceUnit = device: "${utils.escapeSystemdPath device}.device";
> +      fsDevices = map mkDeviceUnit (devices fs);
> +      extractProperty =
> +        prop: options: (map (lib.removePrefix "${prop}=") (builtins.filter (lib.hasPrefix prop) options));
> +      requiredDevices = extractProperty "x-systemd.requires" fs.options;
> +      wantedDevices = extractProperty "x-systemd.wants" fs.options;

I thought it did, but then i read more and then thought it didn’t ^^'
