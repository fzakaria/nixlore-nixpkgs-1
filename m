From: "arthsmn" <arthsmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegraph: init at 0.1.8
Date: Fri, 19 Jan 2024 19:03:13 +0000
Message-ID: <282069.rc1459573089@nixpkgs.nixlore.dev>
In-Reply-To: <282069.patch.74528b8bf9c5@nixpkgs.nixlore.dev>
References: <282069@nixpkgs.nixlore.dev> <282069.patch.74528b8bf9c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282069#discussion_r1459573089
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/telegraph/package.nix b/pkgs/by-name/te/telegraph/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    homepage = "https://github.com/fkinoshita/Telegraph";
> +    changelog = "https://github.com/fkinoshita/Telegraph/releases/v${version}";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ michaelgrahamevans ];
> +    mainProgram = "telegraph";
> +    platforms = platforms.linux;
> +  };
> +}

```suggestion
stdenv.mkDerivation (finalAttrs: {
  pname = "telegraph";
  version = "0.1.8";

  src = fetchFromGitHub {
    owner = "fkinoshita";
    repo = "telegraph";
    rev = "v${finalAttrs.version}";
    hash = "sha256-m36YHIo1PaDunnC12feSAbwwG1+E7s90fzOKskHtIag=";
  };

  nativeBuildInputs = [
    desktop-file-utils
    gobject-introspection
    meson
    ninja
    pkg-config
    wrapGAppsHook4
  ];

  buildInputs = [
    gtk4
    libadwaita
    (python3.withPackages (ps: with ps; [
      pygobject3
    ]))
  ];

  meta = with lib; {
    description = "Write and decode Morse";
    homepage = "https://github.com/fkinoshita/Telegraph";
    changelog = "https://github.com/fkinoshita/Telegraph/releases/v${finalAttrs.version}";
    license = licenses.gpl3Only;
    maintainers = with maintainers; [ michaelgrahamevans ];
    mainProgram = "telegraph";
    platforms = platforms.linux;
  };
})
```
