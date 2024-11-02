From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 19:08:31 +0000
Message-ID: <351790.rc1826688494@nixpkgs.nixlore.dev>
In-Reply-To: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1826688494
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -337,7 +339,9 @@ in lib.recursiveUpdate orig rec {
>  
>    #### dependency changes
>    # it seems to need it to transform fonts
> -  xdvi.deps = (orig.xdvi.deps or []) ++  [ "metafont" ];
> +  xdvi.deps = (orig.xdvi.deps or [ ]) ++ [ "metafont" ];
> +
> +  mltex.deps = (orig.mltex.deps or [ ]) ++ [ "pdftex" ];

Forgot to ask: why is this appearing now? (I'd check myself, but I am struggling to build due to mirror issues.)
