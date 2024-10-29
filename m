From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: 2023-final -> 2024.20241027
Date: Tue, 29 Oct 2024 07:49:59 +0000
Message-ID: <351790.rc1820287495@nixpkgs.nixlore.dev>
In-Reply-To: <351790.rc1819197138@nixpkgs.nixlore.dev>
References: <351790@nixpkgs.nixlore.dev> <351790.rc1819197138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351790#discussion_r1820287495
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -40,10 +40,10 @@ let
> [...]
>        urls = [
> -        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
> -              "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0313-source.tar.xz"
> +        "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${year}/texlive-${year}0312-source.tar.xz"
> +              "ftp://tug.ctan.org/pub/tex/historic/systems/texlive/${year}/texlive-${year}0312-source.tar.xz"
>        ];
> -      hash = "sha256-OHiqDh7QMBwFOw4u5OmtmZxEE0X0iC55vdHI9M6eebk=";
> +      hash = "sha256-e22HzwFmFnD6xFyTEmvtl7mEMTntUQ+XXQR+qTi2/pY=";

```nix
src = fetchsvn {
  url = "svn://tug.org/texlive/branches/branch2024/Build/source";
  rev = 70897;
  hash = "sha256-xSoi26/UJ9gQw7nherMNR6upYZdrwOwW/lMSPQSRTk0=";
};
```
Better yet with url `svn://tug.org/texlive/tags/texlive-2024.2/Build/source`, revision 70951 but you'd have to check if the hash is the same (see https://tug.org/svn/texlive/tags/texlive-2024.2/Build/source/). This is necessary to include:
- https://tug.org/pipermail/tlbuild/2024q1/005519.html
- https://tug.org/pipermail/tlbuild/2024q2/005529.html
