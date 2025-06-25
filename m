From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs-unlock: respect x-systemd mount options
Date: Wed, 25 Jun 2025 07:54:12 +0000
Message-ID: <419473.rc2166051541@nixpkgs.nixlore.dev>
In-Reply-To: <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
References: <419473@nixpkgs.nixlore.dev> <419473.patch.814bbef95e68@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419473#discussion_r2166051541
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

Also, systemd supports e.g. `x-systemd.wants=/dev/foo` rather than `x-systemd.wants=dev-foo.device`, so we probably want to implement the same translation. Specifically, if the value begins with `/dev/`, then it is translated to `${escapeSystemdPath value}.device`; if it begins with `/` but not `/dev/`, then it is translated to `${escapeSystemdPath value}.mount`.

```
x-systemd.wants=/dev/foo => dev-foo.device
x-systemd.wants=/foo/bar => foo-bar.mount
```
