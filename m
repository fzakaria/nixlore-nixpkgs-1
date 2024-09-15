From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sun, 15 Sep 2024 18:52:25 +0000
Message-ID: <337212.rc1760267137@nixpkgs.nixlore.dev>
In-Reply-To: <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.patch.3d0e3156eafb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1760267137
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "cmd/config-translator"
> +    "cmd/amazon-cloudwatch-agent"
> +    # Broken since it hardcodes the package install path. See https://github.com/aws/amazon-cloudwatch-agent/issues/1319.
> +    # "cmd/start-amazon-cloudwatch-agent"
> +    "cmd/amazon-cloudwatch-agent-config-wizard"
> +  ];
> +
> +  nativeBuildInputs = [ coreutils ];

Redundant since `coreutils` is part of stdenv (got a nit in another PR).
