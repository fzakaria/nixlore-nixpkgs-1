From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 21:38:22 +0000
Message-ID: <375846.rc1980271880@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc1979813766@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc1979813766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1980271880
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +              chmod 640 "$UUID_FILE"
> +              chown ${cfg.user}:${cfg.group} "$UUID_FILE"
> +            fi
> +
> +            # Generate SSH
> +            if [ ! -f ${cfg.dataDir}/.ssh/id_rsa ]; then
> +              ${pkgs.openssh}/bin/ssh-keygen -t rsa -b 4096 -N "" -f ${cfg.dataDir}/.ssh/id_rsa
> +              chmod 600 ${cfg.dataDir}/.ssh/id_rsa

That's what I think but I applied it to be safe.
