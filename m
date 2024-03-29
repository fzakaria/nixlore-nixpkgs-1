From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add buildDubPackage and dub-to-nix for building dub based packages
Date: Fri, 29 Mar 2024 12:25:38 +0000
Message-ID: <299618.rc1544454301@nixpkgs.nixlore.dev>
In-Reply-To: <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
References: <299618@nixpkgs.nixlore.dev> <299618.patch.92c8f64c5e0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299618#discussion_r1544454301
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7577,6 +7577,9 @@ with pkgs;
>  
>    dub = callPackage ../development/tools/build-managers/dub { };
>  
> +  inherit (callPackage ../build-support/dlang/dub-support.nix { })
> +    buildDubPackage dub-to-nix makeDubDep;

Why not `dub2nix`?
