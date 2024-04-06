From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sketchybar-app-font: 2.0.12 -> 2.0.16, add meta.passthru.updateScript and include additional artifacts
Date: Sat, 06 Apr 2024 00:54:24 +0000
Message-ID: <297722.rc1554462720@nixpkgs.nixlore.dev>
In-Reply-To: <297722.patch.897a8681d3f0@nixpkgs.nixlore.dev>
References: <297722@nixpkgs.nixlore.dev> <297722.patch.897a8681d3f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297722#discussion_r1554462720
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/sketchybar-app-font/default.nix b/pkgs/data/fonts/sketchybar-app-font/default.nix
> @@ -1,34 +1,83 @@
> [...]
> +    srcs = map (artifact: builtins.getAttr artifact finalAttrs.passthru.sources) artifactList;
>  
> -  src = fetchurl {
> -    url = "https://github.com/kvndrsslr/sketchybar-app-font/releases/download/v${finalAttrs.version}/sketchybar-app-font.ttf";
> -    hash = "sha256-qACf4eWDeubBmJV0ApWidp2ESLREi5qiLliWCXoMBKY=";
> -  };
> +    unpackPhase = ''
> +      for s in $selectedSources; do

Variable not set
