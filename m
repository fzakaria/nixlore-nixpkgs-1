From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Tue, 05 Nov 2024 00:53:39 +0000
Message-ID: <351790.rc1828584091@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1826617105@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1826617105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1828584091
X-GitHub-Login: veprbl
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

Looks like we are already doing it right for `texlive.osda.pkgs`:
```
       error: Package ‘osda-1.4.0-tex’ in pkgs/tools/typesetting/tex/texlive/build-texlive-package.nix:70 has an unfree license (‘lppl13c unfree’), refusing to evaluate.
```
