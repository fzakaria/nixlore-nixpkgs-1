From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switcheroo: init at 2.0.1
Date: Fri, 19 Jan 2024 19:05:50 +0000
Message-ID: <282067.rc1459576923@nixpkgs.nixlore.dev>
In-Reply-To: <282067.patch.7d0fd7c12a20@nixpkgs.nixlore.dev>
References: <282067@nixpkgs.nixlore.dev> <282067.patch.7d0fd7c12a20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282067#discussion_r1459576923
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switcheroo/package.nix b/pkgs/by-name/sw/switcheroo/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    homepage = "https://gitlab.com/adhami3310/Switcheroo";
> +    changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +    mainProgram = "switcheroo";
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "switcheroo";
  version = "2.0.1";

  src = fetchFromGitLab {
    owner = "adhami3310";
    repo = "switcheroo";
    rev = "v${finalAttrs.version}";
    hash = "sha256-3JlI0Co3yuD6fKaKlmz1Vg0epXABO+7cRvm6/PgbGUE=";
  };

  cargoDeps = rustPlatform.fetchCargoTarball {
    inherit src;
    name = "switcheroo-${finalAttrs.version}";
    hash = "sha256-wC57VTJGiN2hDL2Z9fFw5H9c3Txqh30AHfR9o2DbcSk=";
  };

  nativeBuildInputs = [
    blueprint-compiler
    cargo
    desktop-file-utils
    meson
    ninja
    pkg-config
    rustPlatform.cargoSetupHook
    rustc
    wrapGAppsHook4
  ];

  buildInputs = [
    glib
    gtk4
    libadwaita
  ];

  meta = with lib; {
    description = "Convert and manipulate images";
    homepage = "https://gitlab.com/adhami3310/Switcheroo";
    changelog = "https://gitlab.com/adhami3310/Switcheroo/-/releases/v${finalAttrs.version}";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ michaelgrahamevans ];
    mainProgram = "switcheroo";
    platforms = platforms.linux;
  };
})
```
