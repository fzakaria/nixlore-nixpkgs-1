From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/rundeck: init
Date: Mon, 24 Aug 2026 14:11:25 +0000
Message-ID: <375846.rc3844247799@nixpkgs.nixlore.dev>
In-Reply-To: <375846.rc3258158575@nixpkgs.nixlore.dev>
References: <375846@nixpkgs.nixlore.dev> <375846.rc3258158575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375846#discussion_r3844247799
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/rundeck.nix b/nixos/modules/services/web-apps/rundeck.nix
> @@ -0,0 +1,653 @@
> [...]
> +
> +    systemd.tmpfiles.settings."10-rundeck" = {
> +      "${cfg.dataDir}" = {
> +        d = {
> +          mode = "0750";
> +          user = cfg.user;
> +          group = cfg.group;
> +        };

Hi, @drupol 

For now I want to keep it in this state because it allows using systemd DynamicUser.
In case I want to enable it later.

Best Regards
