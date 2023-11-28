From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:45:33 +0000
Message-ID: <270475.rc1408074567@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408074567
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -0,0 +1,114 @@
> [...]
> +        option names, use the "config" name specified in the docs.
> +        For example, to set `--b2-hard-delete` for a B2
> +        remote, use `hard_delete = true` in the
> +        attribute set.
> +        Warning: Secrets set in here will be world-readable in the Nix
> +        store! Consider using the `rcloneConfigFile`
> +        option instead to specify secret values separately. Note that
> +        options set here will override those set in the config file.

Have a look at https://github.com/NixOS/nixpkgs/blob/master/doc/README.md#syntax

The {type}\`var\` syntax can be used a lot of other places in the docstrings as well.

```suggestion

        ::: {.warning}
        Secrets set in here will be world-readable in the Nix
        store! Consider using the {option}`rcloneConfigFile`
        option instead to specify secret values separately. Note that
        options set here will override those set in the config file.
        :::
```
