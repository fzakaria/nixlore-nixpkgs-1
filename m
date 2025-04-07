From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 07 Apr 2025 09:42:04 +0000
Message-ID: <375846.rc2030871971@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979815124@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979815124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r2030871971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +        ];
> +        RestartSec = "10s";
> +        Restart = "always";
> +        TimeoutStartSec = "5min";
> +      };
> +
> +      preStart = ''
> +        cat > ${cfg.configDir}/rundeck-config.properties <<EOF

We can generate the file based on nix options. That should be a problem.

Or am I missing a point here? That could certainly be the case.
