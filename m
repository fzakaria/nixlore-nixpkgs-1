From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Tue, 27 Aug 2024 18:27:28 +0000
Message-ID: <337212.rc1733339253@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1733339253
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix b/nixos/modules/services/monitoring/amazon-cloudwatch-agent.nix
> @@ -0,0 +1,140 @@
> [...]
> +        ExecStart = pkgs.writeShellScript "start-amazon-cloudwatch-agent" ''
> +          ${pkgs.coreutils}/bin/mkdir --parents ${runDir}
> +
> +          ${cfg.package}/bin/config-translator \
> +            -input ${configDir}/amazon-cloudwatch-agent.json \
> +            -input-dir ${configDir}/amazon-cloudwatch-agent.d \
> +            -mode auto \
> +            -output ${runDir}/amazon-cloudwatch-agent.toml

Separate this back into `ExecStartPre` so `ExecStart` only starts the agent.
