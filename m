From: "xiaoxiangmoe" <xiaoxiangmoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notion-app: 4.6.3 -> 4.9.1
Date: Sun, 27 Apr 2025 03:25:44 +0000
Message-ID: <397387.rc2061983125@nixpkgs.nixlore.dev>
In-Reply-To: <397387.rc2061246805@nixpkgs.nixlore.dev>
References: <397387@nixpkgs.nixlore.dev> <397387.rc2061246805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397387#discussion_r2061983125
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/notion-app/package.nix b/pkgs/by-name/no/notion-app/package.nix
> @@ -5,9 +5,7 @@
>    unzip,
>  }:
>  let
> -  info =
> -    (builtins.fromJSON (builtins.readFile ./info.json))."${stdenvNoCC.targetPlatform.system}"
> -      or (throw "notion-app: unsupported system ${stdenvNoCC.targetPlatform.system}");

Because nixpkgs-update will fail on update in Linux if I use `throw`.
see `https://github.com/nix-community/nixpkgs-update/issues/468#issuecomment-2742539063`
