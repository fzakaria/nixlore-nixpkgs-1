From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 18 May 2026 10:33:00 +0000
Message-ID: <375846.rc3258170764@nixpkgs.nixlore.dev>
In-Reply-To: <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.patch.ea9083e1572b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3258170764
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +        User = cfg.user;
> +        Group = cfg.group;
> +        ExecStart = rundeckStartScript;
> +        WorkingDirectory = cfg.dataDir;
> +        RuntimeDirectory = "rundeck";
> +        RuntimeDirectoryMode = "0750";
> +        UMask = "0027";
> +

would be nice to see some more hardening. check out [shh](https://github.com/synacktiv/shh) :)
