From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pangolin: init
Date: Thu, 24 Jul 2025 08:02:52 +0000
Message-ID: <416148.rc2227764235@nixpkgs.nixlore.dev>
In-Reply-To: <416148.rc2223933304@nixpkgs.nixlore.dev>
References: <416148@nixpkgs.nixlore.dev> <416148.rc2223933304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416148#discussion_r2227764235
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pangolin.nix b/nixos/modules/services/networking/pangolin.nix
> @@ -0,0 +1,593 @@
> [...]
> +        "${cfg.dataDir}/config".d = {
> +          user = "pangolin";
> +          group = "fossorial";
> +          mode = "0770";
> +        };
> +        "${cfg.dataDir}/config/letsencrypt".d = {
> +          user = "traefik";
> +          group = "traefik";

Why would that matter? The only user that accesses this file is traefik.
