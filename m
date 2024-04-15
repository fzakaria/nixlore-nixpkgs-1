From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grocy: 4.0.3 -> 4.2.0, build from sources
Date: Mon, 15 Apr 2024 16:15:04 +0000
Message-ID: <296686.rc1566047620@nixpkgs.nixlore.dev>
In-Reply-To: <296686.r2001538690@nixpkgs.nixlore.dev>
References: <296686@nixpkgs.nixlore.dev> <296686.r2001538690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296686#discussion_r1566047620
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grocy.nix b/nixos/modules/services/web-apps/grocy.nix
> @@ -145,7 +145,7 @@ in {
>      services.nginx = {
>        enable = true;
>        virtualHosts."${cfg.hostName}" = mkMerge [
> -        { root = "${cfg.package}/public";
> +        { root = "${cfg.package}/share/php/grocy/public";

This feels like a breaking change for anyone not using the official module (i.e., like me, since I'm using another reverse proxy manually).
Perhaps it should be added to the release notes (and for it to be included into 24.04, it should be merged ~in two days, if I understand correctly~ by the 1st of May; see #303285)

I'd love the opinion of more experienced Nixpkgs members on this.
