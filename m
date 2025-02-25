From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kazumi: 1.5.4 -> 1.5.6
Date: Tue, 25 Feb 2025 20:27:58 +0000
Message-ID: <380274.rc1970497083@nixpkgs.nixlore.dev>
In-Reply-To: <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
References: <380274@nixpkgs.nixlore.dev> <380274.patch.c5a489962fb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380274#discussion_r1970497083
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kazumi/package.nix b/pkgs/by-name/ka/kazumi/package.nix
> @@ -89,25 +93,44 @@ flutter327.buildFlutterApplication rec {
> [...]
> +      media_kit_libs_windows_video = media_kit-hash;
> +      media_kit_video = media_kit-hash;
> +    };
>  
>    postInstall = ''
> -    install -Dm0644 ./assets/linux/io.github.Predidit.Kazumi.desktop $out/share/applications/io.github.Predidit.Kazumi.desktop
> -    install -Dm0644 ./assets/images/logo/logo_linux.png $out/share/icons/hicolor/512x512/apps/io.github.Predidit.Kazumi.png
> +    ln -snf ${mpv}/lib/libmpv.so.2 $out/app/kazumi/lib/libmpv.so.2

This line fixes the broken build, which happened due to the addition of the new broken-symlink-hook. Could you split that into a separate commit, since it's not related to the update?
