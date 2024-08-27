From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 16:42:11 +0000
Message-ID: <337212.rc1733215735@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1733172266@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1733172266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733215735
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

https://github.com/search?q=repo%3Aaws%2Famazon-cloudwatch-agent%20RunAsUser&type=code

It seems to be used by:

* `config-translator`
   * For validation to check for `shared_credential_file` in `common-config.toml` (whose path is specified with the `-config` option) when `agent.run_as_user` isn't `root` (default).
   * Need to let people set the common configuration TOML file in the NixOS module configuration.
* `start-amazon-cloudwatch-agent`
   * For changing the user before starting the agent.
      * We aren't using this init script because of the hardcoded paths issue.
      * We'd also prefer using systemd's `User` option.
