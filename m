From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cabal-desktop: init at 8.0.0
Date: Fri, 07 Feb 2025 23:47:46 +0000
Message-ID: <360039.rc1947332018@nixpkgs.nixlore.dev>
In-Reply-To: <360039.patch.61c64f9bb91d@nixpkgs.nixlore.dev>
References: <360039@nixpkgs.nixlore.dev> <360039.patch.61c64f9bb91d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360039#discussion_r1947332018
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cabal-desktop/package.nix b/pkgs/by-name/ca/cabal-desktop/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/share/cabal-desktop $out/bin $out/lib
> +    mv opt/Cabal/* $out/share/cabal-desktop
> +    mv usr/share/* $out/share/
> +    ln -s $out/share/cabal-desktop/cabal-desktop $out/bin/cabal-desktop
> +  '';

runHook {pre,post}Install
