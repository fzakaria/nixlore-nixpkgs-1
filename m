From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide/nixos: remove `with lib;` part 4
Date: Wed, 28 Aug 2024 21:20:38 +0000
Message-ID: <335631.rc1735304089@nixpkgs.nixlore.dev>
In-Reply-To: <335631.patch.6ebec4f09751@nixpkgs.nixlore.dev>
References: <335631@nixpkgs.nixlore.dev> <335631.patch.6ebec4f09751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335631#discussion_r1735304089
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/k3s/default.nix b/nixos/modules/services/cluster/k3s/default.nix
> @@ -98,7 +96,7 @@ let
>        }
>      );
>  
> -  enabledManifests = with builtins; filter (m: m.enable) (attrValues cfg.manifests);
> +  enabledManifests = with builtins; lib.filter (m: m.enable) (lib.attrValues cfg.manifests);

remove `with builtins;`
