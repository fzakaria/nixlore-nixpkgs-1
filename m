From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicago95-gtk-theme: init at 3.0.1
Date: Fri, 20 Jun 2025 15:56:14 +0000
Message-ID: <418440.rc2159296921@nixpkgs.nixlore.dev>
In-Reply-To: <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
References: <418440@nixpkgs.nixlore.dev> <418440.patch.081780a8ebfb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418440#discussion_r2159296921
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chicago95-gtk-theme/package.nix b/pkgs/by-name/ch/chicago95-gtk-theme/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +    description = "A rendition of everyone's favorite 1995 Microsoft operating system for Linux";
> +    homepage = "https://github.com/grassmunk/Chicago95";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ linuxissuper ];
> +    mainProgram = "chicago95";
> +    platforms = lib.platforms.all;
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "chicago95";
  version = "3.0.1";

  src = fetchFromGitHub {
    owner = "grassmunk";
    repo = "Chicago95";
    rev = "v${finalAttrs.version}";
    hash = "sha256-EHcDIct2VeTsjbQWnKB2kwSFNb97dxuydAu+i/VquBA=";
  };

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/themes
    cp -a Theme/Chicago95 $out/share/themes
    runHook postInstall
  '';

  meta = {
    description = "A rendition of everyone's favorite 1995 Microsoft operating system for Linux";
    homepage = "https://github.com/grassmunk/Chicago95";
    license = with lib.licenses; [
      gpl3Plus # generally
      mit # for the lightdm greeter
    ];
    maintainers = with lib.maintainers; [ linuxissuper ];
    mainProgram = "chicago95";
    platforms = lib.platforms.all;
  };
})
```

`finalAttrs` pattern is preferred over `rec` to help with overrides.
Also removes usage of `with lib;` across the whole meta.
More accurate licensing.
