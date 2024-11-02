From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Sat, 02 Nov 2024 18:11:20 +0000
Message-ID: <351790.rc1826617105@nixpkgs.nixlore.dev>
In-Reply-To: <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.patch.7cd5f8cda004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1826617105
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix b/pkgs/tools/typesetting/tex/texlive/tlpdb-overrides.nix
> @@ -354,7 +358,22 @@ in lib.recursiveUpdate orig rec {
> [...]
> +  minim-xmp.license = [ "eupl12" ];
> +  # tlpdb lists license as "other-nonfree", and CTAN clarifies https://new.ctan.org/pkg/osda
> +  osda.license = [
> +    "lppl13c"
> +    "unfree"
> +  ];
> +  # hence we can't include this by default
> +  collection-publishers.deps = builtins.filter (dep: dep != "osda") orig.collection-publishers.deps;

Uh, the nonfree bit seems to be the trademarked logo therein, which can only be used 'distributed in order to refer to the Workshop on Open-Source Design Automation'.

It appears that Debian unstable distributes osda, so I'd say it is fine to keep it in Nixpkgs and in collection-publishers.

(If we do not want to include it, then we must remove the package altogether, or it will make its way to the binary cache.)
