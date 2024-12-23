From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotultimate: init at 2025.2.4
Date: Mon, 23 Dec 2024 05:29:30 +0000
Message-ID: <348402.rc1895266336@nixpkgs.nixlore.dev>
In-Reply-To: <348402.rc1832940585@nixpkgs.nixlore.dev>
References: <348402@nixpkgs.nixlore.dev> <348402.rc1832940585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348402#discussion_r1895266336
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -38874,4 +38875,6 @@ with pkgs;
>    dillo = callPackage ../by-name/di/dillo/package.nix {
>      fltk = fltk13;
>    };
> +
> +  dotultimate = recurseIntoAttrs (callPackages ../development/tools/misc/dotultimate {});

You would need to add a dotultimate package, maybe just a symlink join of the two tools if that makes sense here. Then you can add the other packages in the same directory and reference them in passthru.

Users could choose between dotultimate, dotultimate.dotmemory, dotultimate.dottrace then.
