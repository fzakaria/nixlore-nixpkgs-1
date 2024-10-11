From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Fri, 11 Oct 2024 09:39:52 +0000
Message-ID: <334482.rc1796704571@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795810606@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795810606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1796704571
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pr-tracker.nix b/nixos/modules/services/web-apps/pr-tracker.nix
> @@ -0,0 +1,315 @@
> [...]
> +        }
> +      }/bin/pr-tracker-pre";
> +
> +      commonUnitSettings = {
> +        User = cfg.user;
> +        Group = cfg.group;
> +
> +        StateDirectory = builtins.baseNameOf cfg.dataDir;

The easiest way would be to just hardcode /var/lib and don't worry about. We could also do your suggestion but who really tests this and makes sure it continues to work? IMO not worth the effort.
