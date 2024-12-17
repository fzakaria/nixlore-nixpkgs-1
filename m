From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] foxglove-studio: init at 2.18.1
Date: Tue, 17 Dec 2024 22:14:36 +0000
Message-ID: <366007.rc1889297678@nixpkgs.nixlore.dev>
In-Reply-To: <366007.rc1889279735@nixpkgs.nixlore.dev>
References: <366007@nixpkgs.nixlore.dev> <366007.rc1889279735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366007#discussion_r1889297678
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/foxglove-studio/package.nix b/pkgs/by-name/fo/foxglove-studio/package.nix
> @@ -0,0 +1,106 @@
> [...]
> +  xorg,
> +}:
> +stdenv.mkDerivation rec {
> +  name = "foxglove-studio";
> +  version = "2.18.1";
> +
> +  src = fetchurl {
> +    url = "https://get.foxglove.dev/desktop/latest/foxglove-studio-latest-linux-amd64.deb?_gl=1*14ju825*_gcl_au*NzYzMDc1MzM1LjE3MzM4NTg1ODk.";

No — the thing is that with Nix, we like download links to be stable and always return the same file (i.e. that it is reproducible). With a latest download link, once upstream releases a new version, the file you'll download is different (since it now points to the new release), and thus the link is not reproducible anymore. 

TL;DR leave the version as is, and simply change the URL to look like what I've suggested.

Also, if you don't have a Darwin system (neither do I), you should look at how other packages have done it (hint: try grepping for `undmg`) and just copy over what they've done. CI will hopefully tell you if something went wrong :)
