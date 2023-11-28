From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-restic-exporter: init at 1.4.0
Date: Tue, 28 Nov 2023 16:16:01 +0000
Message-ID: <270475.rc1408032379@nixpkgs.nixlore.dev>
In-Reply-To: <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
References: <270475@nixpkgs.nixlore.dev> <270475.patch.d1f031cbbdca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270475#discussion_r1408032379
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/exporters/restic.nix b/nixos/modules/services/monitoring/prometheus/exporters/restic.nix
> @@ -0,0 +1,114 @@
> [...]
> +        `--drive-use-trash`, which does not take a value,
> +        set the value to the Boolean `true`.
> +      '';
> +    };
> +
> +    rcloneConfig = mkOption {
> +      type = with types; nullOr (attrsOf (oneOf [ str bool ]));
> +      default = null;

The `null` doesn't seem to be a deciding factor in anything other than what to merge in the config. Maybe we could reduce some complexity by changing the type of this to non-nullable attrs with default `{ }`, and merging unconditionally?
```suggestion
    rcloneOptions = mkOption {
      type = with types; attrsOf (oneOf [ str bool ]);
      default = { };
      description = lib.mdDoc ''
        Options to pass to rclone to control its behavior.
        See <https://rclone.org/docs/#options> for
        available options. When specifying option names, strip the
        leading `--`. To set a flag such as
        `--drive-use-trash`, which does not take a value,
        set the value to the Boolean `true`.
      '';
    };

    rcloneConfig = mkOption {
      type = with types; attrsOf (oneOf [ str bool ]);
      default = { };
```
