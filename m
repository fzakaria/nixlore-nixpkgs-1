From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Move Ada packages into own namespace
Date: Sun, 25 Feb 2024 16:13:50 +0000
Message-ID: <283123.rc1501851549@nixpkgs.nixlore.dev>
In-Reply-To: <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
References: <283123@nixpkgs.nixlore.dev> <283123.patch.e76c51f28948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283123#discussion_r1501851549
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16075,6 +16075,13 @@ with pkgs;
>      bintools = bintoolsDualAs;
>    });
>  
> +  gnat12Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat12; });
> +  gnat13Packages = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat13; });
> +  gnatPackages   = recurseIntoAttrs (callPackage ./ada-packages.nix { gnat = buildPackages.gnat; });

Would still be nice to make this an alias to avoid duplicate eval work. Maybe move it next to the binding for `gnat = `, so you can't forget to update it?
