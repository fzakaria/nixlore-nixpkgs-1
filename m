From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:12:10 +0000
Message-ID: <387158.rc2717335371@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717335371
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,39 +3,200 @@
> [...]
> +    ##########
> +    # Copy BoCA
> +    cp -r ${lib.getLib boca}/lib/boca $out
> +    ln -s $out/boca/boca.1.0.so       $out/libboca-1.0.so.3
> +
> +    ##########
> +    # Copy fre:ac
> +    install -Dm 444 COPYING Readme* $out

We don't want to place this at $out but rather $out/share/freac/ or so
