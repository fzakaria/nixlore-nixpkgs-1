From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] mercury-browser-bin: init at 122.0.2
Date: Tue, 06 Feb 2024 15:59:59 +0000
Message-ID: <261805.rc1480086416@nixpkgs.nixlore.dev>
In-Reply-To: <261805@nixpkgs.nixlore.dev>
References: <261805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261805#discussion_r1480086416
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mercury-browser/package.nix b/pkgs/by-name/me/mercury-browser/package.nix
> @@ -0,0 +1,149 @@
> [...]
> +    substituteInPlace $out/share/applications/mercury-browser.desktop \
> +      --replace Exec=mercury-browser Exec=$out/bin/mercury-browser \
> +      --replace StartupWMClass=mercury StartupWMClass=mercury-default \
> +      --replace Icon=mercury Icon=$out/share/icons/hicolor/512x512/apps/mercury.png
> +    addAutoPatchelfSearchPath $out/lib/mercury
> +    substituteInPlace $out/bin/mercury-browser \
> +      --replace 'export LD_LIBRARY_PATH' "export LD_LIBRARY_PATH=\$LD_LIBRARY_PATH:${
> +        lib.makeLibraryPath buildInputs

With autopatchelfHook we shouldn't be required to set LD_LIBRARY_PATH for everything
