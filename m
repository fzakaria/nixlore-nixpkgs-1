From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paper-clip: init at 4.0
Date: Fri, 19 Jan 2024 19:00:35 +0000
Message-ID: <282070.rc1459568999@nixpkgs.nixlore.dev>
In-Reply-To: <282070.patch.e608bc1aaf32@nixpkgs.nixlore.dev>
References: <282070@nixpkgs.nixlore.dev> <282070.patch.e608bc1aaf32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282070#discussion_r1459568999
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/paper-clip/package.nix b/pkgs/by-name/pa/paper-clip/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    homepage = "https://github.com/Diego-Ivan/Paper-Clip";
> +    changelog = "https://github.com/Diego-Ivan/Paper-Clip/releases/tag/v${version}";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +    mainProgram = "pdf-metadata-editor";
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "paper-clip";
  version = "4.0";

  src = fetchFromGitHub {
    owner = "Diego-Ivan";
    repo = "paper-clip";
    rev = "v${finalAttrs.version}";
    hash = "sha256-8RZE6YzoJ98D++w7v007cdurMdfZoX3oQvN94F1d9cI=";
  };

  nativeBuildInputs = [
    desktop-file-utils
    meson
    ninja
    pkg-config
    vala
    wrapGAppsHook4
  ];

  buildInputs = [
    exempi
    glib
    gtk4
    libadwaita
    poppler
  ];

  meta = with lib; {
    description = "Edit PDF document metadata";
    homepage = "https://github.com/Diego-Ivan/Paper-Clip";
    changelog = "https://github.com/Diego-Ivan/Paper-Clip/releases/tag/v${finalAttrs.version}";
    license = licenses.gpl3Plus;
    maintainers = with maintainers; [ michaelgrahamevans ];
    mainProgram = "pdf-metadata-editor";
    platforms = platforms.linux;
  };
})
```
