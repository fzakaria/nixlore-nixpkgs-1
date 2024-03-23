From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefoxpwa: init at 2.11.1
Date: Sat, 23 Mar 2024 16:49:33 +0000
Message-ID: <263404.rc1536660770@nixpkgs.nixlore.dev>
In-Reply-To: <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
References: <263404@nixpkgs.nixlore.dev> <263404.patch.c3a1620624bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263404#discussion_r1536660770
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/firefoxpwa/package.nix b/pkgs/by-name/fi/firefoxpwa/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  buildInputs = [ openssl ];
> +
> +  FFPWA_EXECUTABLES = ""; # .desktop entries generated without any store path references
> +  FFPWA_SYSDATA = "${placeholder "out"}/share/firefoxpwa";
> +  completions = "target/${stdenv.targetPlatform.config}/release/completions";
> +
> +  gtk_modules = map (x: x + x.gtkModule) [ libcanberra-gtk3 ];
> +  libs = let libs = lib.optionals stdenv.isLinux [ udev libva mesa libnotify xorg.libXScrnSaver cups pciutils ] ++ gtk_modules ++ extraLibs; in lib.makeLibraryPath libs + ":" + lib.makeSearchPathOutput "lib" "lib64" libs;

```suggestion
  libs = let libs = lib.optionals stdenv.isLinux [ udev libva mesa libnotify xorg.libXScrnSaver cups pciutils ] ++ gtk_modules ++ extraLibs ++ lib.makeSearchPathOutput "lib" "lib64" libs; in lib.makeLibraryPath libs;
```
