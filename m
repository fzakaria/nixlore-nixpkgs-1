From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Tue, 04 Mar 2025 16:34:26 +0000
Message-ID: <375846.rc1979817679@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r1979817679
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,550 @@
> [...]
> +        framework.ssh.timeout = ${toString cfg.sshTimeout}
> +        rundeck.server.uuid = ${
> +          if toString cfg.serverUUID == "" then "$(cat ${cfg.dataDir}/.uuid)" else toString cfg.serverUUID
> +        }
> +        EOF
> +
> +        if [ -f ${cfg.dataDir}/etc/framework.properties ]; then
> +          cp -a "${cfg.configDir}/framework.properties" "${cfg.dataDir}/etc/framework.properties"

We want to use tmpfiles here too and a symlink if possible
