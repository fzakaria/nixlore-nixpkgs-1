From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-comp: optional XWayland and Systemd
Date: Tue, 23 Jan 2024 10:34:25 +0000
Message-ID: <282410.rc1463061210@nixpkgs.nixlore.dev>
In-Reply-To: <282410.patch.55d718922107@nixpkgs.nixlore.dev>
References: <282410@nixpkgs.nixlore.dev> <282410.patch.55d718922107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282410#discussion_r1463061210
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-comp/package.nix b/pkgs/by-name/co/cosmic-comp/package.nix
> @@ -57,10 +73,16 @@ rustPlatform.buildRustPackage {
> [...]
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          xorg.libX11
> +          xorg.libXcursor
> +          xorg.libXi
> +          xorg.libXrandr
> +        ]
> +      } \

We don't know what line comes after this if we don't include the useXwayland stuff, so some unexpected line might end up getting added on to this one.

We could unconditionally insert a blank line after (or just in the non-Xwayland case), but it might be better to do what lots of other packages do and build up a shell array for wrapProgram args.
