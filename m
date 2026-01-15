From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] vintagestory: modernize
Date: Thu, 15 Jan 2026 08:38:00 +0000
Message-ID: <420002.rc2693451931@nixpkgs.nixlore.dev>
In-Reply-To: <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
References: <420002@nixpkgs.nixlore.dev> <420002.patch.cdfe9595794d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420002#discussion_r2693451931
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vintagestory/package.nix b/pkgs/by-name/vi/vintagestory/package.nix
> @@ -93,39 +88,48 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +     find "$out/share/vintagestory/assets/" -not -path "*/fonts/*" -regex ".*/.*[A-Z].*" | while read -r file; do
> +       local filename="$(basename -- "$file")"
> +       ln -sf "$filename" "''${file%/*}"/"''${filename,,}"
> +     done
> +  '';
> +
> +  doInstallCheck = true;
> +  installCheckInputs = [ versionCheckHook ];

```suggestion
  installCheckInputs = [ versionCheckHook ];

  passthru = {
    runtimeLibs = [
      cairo
      libGLU
      libglvnd
      pipewire
      libpulseaudio
    ]
    ++ lib.optionals x11Support [
      xorg.libX11
      xorg.libXi
      xorg.libXcursor
    ]
    ++ lib.optionals waylandSupport [
      wayland
      libxkbcommon
    ];
  };
```
