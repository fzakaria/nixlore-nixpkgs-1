From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 16:10:17 +0000
Message-ID: <337212.rc1733172266@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733172266
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,140 @@
> [...]
> +        # This program:
> +        # 1. Runs "config-translator" to translate the input JSON configuration files into separate TOML (for CloudWatch Logs + Metrics),
> +        #    YAML (for X-Ray + OpenTelemetry), and JSON (for environment variables) configuration files.
> +        # 2. Runs "amazon-cloudwatch-agent" with the paths to these generated files.
> +        #
> +        # Re-implementing as a shell script.
> +        ExecStart = pkgs.writeShellScript "start-amazon-cloudwatch-agent" ''
> +          ${pkgs.coreutils}/bin/mkdir --parents ${runDir}

The CloudWatch Agent configuration supports an `agent.run_as_user` value.

Should probably swap to systemd's `*Directory` options and make `ExecStart` use the `$*_DIRECTORY` environment variables instead so the agent can be run as root or non-root.
