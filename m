From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: optional XWayland and Systemd
Date: Mon, 22 Jan 2024 11:45:14 +0000
Message-ID: <282410.rc1461743867@nixpkgs.nixlore.dev>
In-Reply-To: <282410.patch.55d718922107@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev> <282410.patch.55d718922107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410#discussion_r1461743867
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -55,7 +71,7 @@ rustPlatform.buildRustPackage {
>  
>    # These libraries are only used by the X11 backend, which will not
>    # be the common case, so just make them available, don't link them.
> -  postInstall = ''
> +  postInstall = lib.optionalString useXWayland ''
>      wrapProgram $out/bin/cosmic-comp \
>        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [
>          xorg.libX11 xorg.libXcursor xorg.libXi xorg.libXrandr

These are unrelated to Xwayland — they're for running the compositor itself as an X11 window.  So they shouldn't be behind the same option.
