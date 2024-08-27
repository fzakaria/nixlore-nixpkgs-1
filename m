From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 17:58:47 +0000
Message-ID: <337212.rc1733307418@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733307418
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,140 @@
> [...]
> +    environment.etc = {
> +      "amazon-cloudwatch-agent/amazon-cloudwatch-agent.json".text = builtins.toJSON cfg.settings;
> +      # We don't use the multiple JSON configuration files feature,
> +      # but "config-translator" will log a benign error if the "-input-dir" option is omitted or is a non-existent directory.
> +      #
> +      # Create a placeholder to hide this benign error log. This prevents false-positives if users filter for "error" in the agent logs.
> +      "amazon-cloudwatch-agent/amazon-cloudwatch-agent.d/placeholder.json".text = builtins.toJSON { };
> +    };

These should go in the Nix store instead of `/etc` so it's readable by both root and non-root users (use [text writing trivial builders](https://nixos.org/manual/nixpkgs/unstable#trivial-builder-text-writing)). There isn't any sensitive information in here.
