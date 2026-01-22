From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freac: fix codec support
Date: Thu, 22 Jan 2026 15:15:50 +0000
Message-ID: <387158.rc2717350053@nixpkgs.nixlore.dev>
In-Reply-To: <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
References: <387158@nixpkgs.nixlore.dev> <387158.patch.e73c559af612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387158#discussion_r2717350053
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freac/package.nix b/pkgs/by-name/fr/freac/package.nix
> @@ -3,39 +3,200 @@
> [...]
> +    install -Dm 444 metadata/org.freac.freac.desktop           $out/usr/share/applications/
> +    install -Dm 444 metadata/org.freac.freac.appdata.xml       $out/usr/share/metainfo/
> +    ln -s $out/usr/share/applications/org.freac.freac.desktop  $out/org.freac.freac.desktop
> +    install -Dm 444 icons/freac.png                            $out/org.freac.freac.png
> +
> +    ##########
> +    # Copy other dependencies
> +    install -Dm 444 ${lib.getLib libcdio}/lib/libcdio.so.19        $out

Those should go to $out/lib
