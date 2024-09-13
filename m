From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestudio: init at unstable-2024-07-11
Date: Fri, 13 Sep 2024 15:57:50 +0000
Message-ID: <326358.rc1759113683@nixpkgs.nixlore.dev>
In-Reply-To: <326358.rc1758718889@nixpkgs.nixlore.dev>
References: <326358@nixpkgs.nixlore.dev> <326358.rc1758718889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326358#discussion_r1759113683
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ic/icestudio/package.nix b/pkgs/by-name/ic/icestudio/package.nix
> @@ -0,0 +1,99 @@
> [...]
> +  '';
> +
> +  installPhase = ''
> +    cp -r dist/tmp $out
> +    mkdir -p $out/share/applications
> +    cp res/AppImage/icestudio.AppDir/Icestudio.desktop $out/share/applications/
> +    substituteInPlace $out/share/applications/Icestudio.desktop \
> +      --replace-fail "/usr/bin/icestudio" "$out/bin/icestudio"

Probably not, but it has the advantage of allowing you to add things that are not in the upstream file (like categories for example) and it circumvents the need to patching.

You can copy the existing file if you want, but you should probably move the patching to a phase like `postPatch`. I don't think it makes sense to have it in the `installPhase`.

Also, you should copy the icon as well.
