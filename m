From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 08:35:41 +0000
Message-ID: <419473.rc2166142033@nixpkgs.nixlore.dev>
In-Reply-To: <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev> <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#discussion_r2166142033
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -93,19 +93,27 @@ let
> [...]
>        mountUnit = "${utils.escapeSystemdPath (prefix + (lib.removeSuffix "/" fs.mountPoint))}.mount";
>        device = firstDevice fs;
> -      deviceUnit = "${utils.escapeSystemdPath device}.device";
> +      mkDeviceUnit = device: "${utils.escapeSystemdPath device}.device";
> +      deviceUnit = mkDeviceUnit device;
> +      extractProperty =
> +        prop: options: (map (lib.removePrefix "${prop}=") (builtins.filter (lib.hasPrefix prop) options));
> +      normalizeUnits = unit: if lib.hasPrefix "/" unit then mkDeviceUnit unit else unit;

It needs to handle `/dev/` paths and other paths differently.

```suggestion
      mkMountUnit = path: "${utils.escapeSystemdPath path}.mount";
      normalizeUnits =
        unit:
        if lib.hasPrefix "/dev/" unit then
          mkDeviceUnit unit
        else if lib.hasPrefix "/" unit then
          mkMountUnit unit
        else
          unit;
```
