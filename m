From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use historic mirrors only for final releases
Date: Sun, 30 Mar 2025 12:32:05 +0000
Message-ID: <394567.rc2020145177@nixpkgs.nixlore.dev>
In-Reply-To: <394567.rc2020139881@nixpkgs.nixlore.dev>
References: <394567@nixpkgs.nixlore.dev> <394567.rc2020139881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394567#discussion_r2020145177
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/default.nix b/pkgs/tools/typesetting/tex/texlive/default.nix
> @@ -57,12 +57,12 @@ let
> [...]
>      # tlnet-final snapshot; used when texlive.tlpdb is frozen
>      # the TeX Live yearly freeze typically happens in mid-March
>      "http://ftp.math.utah.edu/pub/tex/historic/systems/texlive/${toString version.texliveYear}/tlnet-final"
>      "ftp://tug.org/texlive/historic/${toString version.texliveYear}/tlnet-final"
> -  ] ++ [
> +  ] else [
>      # CTAN mirrors
>      "https://mirror.ctan.org/systems/texlive/tlnet"

It is used in build-texlive-package.nix to download the containers. The comments do not explain a lot, but the idea is that while CTAN changes constantly, most packages are not updated often (or ever) and so can be downloaded directly from CTAN. Since the packages have a revision number in the file name, we receive 404 from CTAN when a package has changed, and when that happens we fall back to texlive.info.

However, texlive.tlpdb.xz does not have a revision number in its name, so we are forced to use texlive.info to download the snapshot we want. We do this by selecting the last mirror in tlpdbxz. It's not elegant by far, but it works so long as we remember not to mess it up.
