From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/matter-server: init
Date: Sun, 29 Oct 2023 10:13:00 +0000
Message-ID: <264087.rc1375407669@nixpkgs.nixlore.dev>
In-Reply-To: <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
References: <264087@nixpkgs.nixlore.dev> <264087.patch.c0846f900a71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264087#discussion_r1375407669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/matter-server.nix b/nixos/modules/services/home-automation/matter-server.nix
> @@ -0,0 +1,123 @@
> [...]
> +      description = "CSA Vendor ID to advertise to devices on the network.";
> +    };
> +
> +    storagePath = mkOption {
> +      type = types.nonEmptyStr;
> +      default = "matter-server";
> +      description = mdDoc "Directory name under `/var/lib/` to store persistent data. Specifying `\"matter-server\"` indicates the directory `/var/lib/matter-server`";
> +    };

```suggestion
```

Instead of exposing a storage-path, let's drop this option and people who want to store their state elsewhere can configure a bind mount on top of `/var/lib/matter-server`.

Systemd handles mounts on top of those directories extremely well, e.g. by setting up a dependency for the mount point on the unit.
