From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 10 Mar 2025 10:21:12 +0000
Message-ID: <375846.rc1987000894@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979815124@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979815124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1987000894
X-GitHub-Login: liberodark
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

tmpfiles would be great for simple static file.
But in this case im not sure that would be the best approach.
