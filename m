From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: 2.8 -> 2.10
Date: Wed, 26 Feb 2025 19:46:31 +0000
Message-ID: <348116.rc1972285439@nixpkgs.nixlore.dev>
In-Reply-To: <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
References: <348116@nixpkgs.nixlore.dev> <348116.patch.031bb6a8eb42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348116#discussion_r1972285439
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/fop/package.nix b/pkgs/by-name/fo/fop/package.nix
> @@ -1,60 +1,43 @@
> [...]
> -  src = fetchurl {
> -    url = "mirror://apache/xmlgraphics/fop/fop-${finalAttrs.version}-src.tar.gz";
> -    hash = "sha256-b7Av17wu6Ar/npKOiwYqzlvBFSIuXTpqTacM1sxtBvc=";
> +  src = fetchFromGitHub {
> +    owner = "apache";
> +    repo = "xmlgraphics-fop";
> +    rev = "refs/tags/${lib.replaceStrings [ "." ] [ "_" ] version}";
> +    hash = "sha256-vp2+RTARdTRuuXBlB956tn7qsKc6baG4qEYe3c4XtFk=";

The sources from GitHub do not include required jar files, e.g. `xmlgraphics-commons-2.10.jar`.
```suggestion
  src = fetchurl {
    url = "https://dlcdn.apache.org/xmlgraphics/fop/source/fop-${version}-src.tar.gz";
    hash = "sha256-tYgeDSaoNpE+pH8lp14w2YZY3AQD8+HJZ6DZOG6LgU8=";
```
