From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/certspotter: restart on failure; run after network-online
Date: Sat, 09 Dec 2023 02:26:50 +0000
Message-ID: <268820.rc1421213441@nixpkgs.nixlore.dev>
In-Reply-To: <268820.rc1421177162@nixpkgs.nixlore.dev>
References: <268820@nixpkgs.nixlore.dev> <268820.rc1421177162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268820#discussion_r1421213441
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/certspotter.nix b/nixos/modules/services/monitoring/certspotter.nix
> @@ -133,6 +133,8 @@ in
>        serviceConfig = {
>          User = "certspotter";
>          Group = "certspotter";
> +        Restart = "on-failure";
> +        RestartSec = "10s";

restarting is a cheap operation in this case, and ~10 second delays are very common (just `grep Restart nixpkgs`)
