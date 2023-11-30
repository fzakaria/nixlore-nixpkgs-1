From: "shyim" <shyim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensearch: link plugins from opensearch package
Date: Thu, 30 Nov 2023 19:03:51 +0000
Message-ID: <265193.rc1411145662@nixpkgs.nixlore.dev>
In-Reply-To: <265193.rc1411129473@nixpkgs.nixlore.dev>
References: <265193@nixpkgs.nixlore.dev> <265193.rc1411129473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265193#discussion_r1411145662
X-GitHub-Login: shyim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/opensearch.nix b/nixos/modules/services/search/opensearch.nix
> @@ -186,6 +198,13 @@ in
>                shopt -s inherit_errexit
>  
>                # Install plugins
> +
> +              # remove plugins directory if it is empty.
> +              if [ -z "$(ls -A ${cfg.dataDir}/plugins)" ]; then
> +                rm -r "${cfg.dataDir}/plugins"

yes does. https://github.com/NixOS/nixpkgs/pull/271243
