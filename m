From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/pr-tracker: init module
Date: Thu, 10 Oct 2024 18:00:16 +0000
Message-ID: <334482.rc1795879593@nixpkgs.nixlore.dev>
In-Reply-To: <334482.rc1795810606@nixpkgs.nixlore.dev>
References: <334482@nixpkgs.nixlore.dev> <334482.rc1795810606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334482#discussion_r1795879593
X-GitHub-Login: matt1432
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

Hmm, what should I do about that? Make StateDirectory optional if cfg.dataDir is not default?
