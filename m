From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: let users specify configuration file paths
Date: Sun, 24 Nov 2024 20:50:42 +0000
Message-ID: <358559.rc1855532293@nixpkgs.nixlore.dev>
In-Reply-To: <358559.rc1855518149@nixpkgs.nixlore.dev>
References: <358559@nixpkgs.nixlore.dev> <358559.rc1855518149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358559#discussion_r1855532293
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
> @@ -10,27 +10,52 @@ let
> [...]
>    # We don't use the multiple JSON configuration files feature,
>    # but "config-translator" will log a benign error if the "-input-dir" option is omitted or is a non-existent directory.
>    #
>    # Create an empty directory to hide this benign error log. This prevents false-positives if users filter for "error" in the agent logs.
>    configurationDirectory = pkgs.runCommand "amazon-cloudwatch-agent.d" { } "mkdir $out";
> +
> +  # Import the resolved configuration file to get "agent.run_as_user".
> +  configuration = lib.importJSON configurationFile;

We can use `builtins.pathExists` to try and extract the configuration if it exists, but the systemd unit will drift if a mutable configuration file is changed without being followed by a `nixos-rebuild`.
