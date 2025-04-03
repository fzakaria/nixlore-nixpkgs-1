From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/codeberg-pages: init
Date: Thu, 03 Apr 2025 11:24:01 +0000
Message-ID: <395725.rc2026798222@nixpkgs.nixlore.dev>
In-Reply-To: <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
References: <395725@nixpkgs.nixlore.dev> <395725.patch.1d108073d9d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395725#discussion_r2026798222
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
> @@ -0,0 +1,148 @@
> [...]
> +        after = [ "network.target" ];
> +        wantedBy = [ "multi-user.target" ];
> +        environment = cfg.settings;
> +        serviceConfig = {
> +          Type = "simple";
> +          User = cfg.user;
> +          Group = cfg.group;
> +          StateDirectory = cfg.stateDir;

`StateDirectory` will create e.g: `/var/lib/var/lib/codeberge-pages` (i.e: a subdirectory of `/var/lib`).

You probably want to use _either_ `StateDirectory` or `tmpfiles` (I'd rely on `StateDirectory` unless a use-case for storing it outside of `/var/lib` is given).
