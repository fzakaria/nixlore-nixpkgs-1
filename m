From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libqglviewer: fix on darwin + add to qt6Packages
Date: Mon, 27 Jan 2025 15:25:54 +0000
Message-ID: <348549.rc1930713927@nixpkgs.nixlore.dev>
In-Reply-To: <348549.rc1930709737@nixpkgs.nixlore.dev>
References: <348549@nixpkgs.nixlore.dev> <348549.rc1930709737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348549#discussion_r1930713927
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqglviewer/default.nix b/pkgs/development/libraries/libqglviewer/default.nix
> @@ -1,28 +1,38 @@
> [...]
>  
> -stdenv.mkDerivation rec {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libqglviewer";
>    version = "2.9.1";
>  
>    src = fetchurl {
> -    url = "http://www.libqglviewer.com/src/libQGLViewer-${version}.tar.gz";

```nix
  src = fetchFromGitHub {
    owner = "GillesDebunne";
    repo = "libQGLViewer";
    tag = "v${finalAttrs.version}";
    hash = "sha256-T8KAcw3cXbp0FZm53OjlQBnUvLRFdoj80dIQzQY0/yw=";
  };
```

(make sure to recompute the hash and not copy over the one of the previous tarball)
