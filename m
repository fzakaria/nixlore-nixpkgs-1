From: "commiterate" <commiterate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-cloudwatch-agent: init at 1.300049.1
Date: Sat, 09 Nov 2024 23:29:48 +0000
Message-ID: <337212.rc1835546772@nixpkgs.nixlore.dev>
In-Reply-To: <337212.rc1835545785@nixpkgs.nixlore.dev>
References: <337212@nixpkgs.nixlore.dev> <337212.rc1835545785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337212#discussion_r1835546772
X-GitHub-Login: commiterate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix b/pkgs/by-name/am/amazon-cloudwatch-agent/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    "cmd/amazon-cloudwatch-agent-config-wizard"
> +  ];
> +
> +  # See https://github.com/aws/amazon-cloudwatch-agent/blob/v1.300048.1/Makefile#L57-L64.
> +  #
> +  # Needed for "amazon-cloudwatch-agent -version" to not show "Unknown".
> +  postInstall = ''
> +    mkdir --parents $out/bin

Ah good point. Should already be present during `postInstall` since the binaries are already in the output.
