From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: use historic mirrors only for final releases
Date: Sun, 30 Mar 2025 12:09:32 +0000
Message-ID: <394567.rc2020139881@nixpkgs.nixlore.dev>
In-Reply-To: <394567.patch.2a874ff3c70a@nixpkgs.nixlore.dev>
References: <394567@nixpkgs.nixlore.dev> <394567.patch.2a874ff3c70a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394567#discussion_r2020139881
X-GitHub-Login: FliegendeWurst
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

I was wondering about this URL too. The `tlpdbxz` fetcher below specifically excludes it, is it used somewhere else?
