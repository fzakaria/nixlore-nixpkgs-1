From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:55:49 +0000
Message-ID: <270475.rc1408088221@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408088221
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -0,0 +1,114 @@
> [...]
> +      type = with types; nullOr path;
> +      default = null;
> +      description = lib.mdDoc ''
> +        Path to the file containing rclone configuration. This file
> +        must contain configuration for the remote specified in this backup
> +        set and also must be readable by root. Options set in
> +        `rcloneConfig` will override those set in this
> +        file.

This seems like a source of issues that could be painful to debug, so I'll mark it with `caution`. Consider adding the same message to the other option as well.

```suggestion
        set and also must be readable by root.
        
        ::: {.caution}
        Options set in `rcloneConfig` will override those set in this
        file.
        :::
```
