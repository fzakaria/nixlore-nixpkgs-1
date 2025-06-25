From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 07:50:08 +0000
Message-ID: <419473.rc2166043491@nixpkgs.nixlore.dev>
In-Reply-To: <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev> <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#discussion_r2166043491
X-GitHub-Login: ElvishJerricco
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

These aren't necessarily devices; they can be any systemd unit. So I'd name these variables e.g. `wantedUnits`.
