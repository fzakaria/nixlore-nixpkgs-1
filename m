From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immich-go: 0.25.2 -> 0.25.3
Date: Fri, 25 Apr 2025 08:47:25 +0000
Message-ID: <400039.rc2059829376@nixpkgs.nixlore.dev>
In-Reply-To: <400039.patch.e4813e6e1a96@nixpkgs.nixlore.dev>
References: <400039@nixpkgs.nixlore.dev> <400039.patch.e4813e6e1a96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400039#discussion_r2059829376
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich-go/package.nix b/pkgs/by-name/im/immich-go/package.nix
> @@ -48,6 +48,8 @@ buildGoModule rec {
>      ldflags+=" -X github.com/simulot/immich-go/Date=$(cat SOURCE_DATE)"
>    '';
>  
> +  __darwinAllowLocalNetworking = true;

In general I would prefer to disable the affected tests, but not sure if this is possible in `buildGoModules` and since this only affects Darwin it is fine.
