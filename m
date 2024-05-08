From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt-monado: init at 0-unstable-2024-06-21
Date: Wed, 08 May 2024 16:02:10 +0000
Message-ID: <295107.rc1594277414@nixpkgs.nixlore.dev>
In-Reply-To: <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
References: <295107@nixpkgs.nixlore.dev> <295107.patch.f3d063820018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295107#discussion_r1594277414
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/basalt-monado/package.nix b/pkgs/by-name/ba/basalt-monado/package.nix
> @@ -0,0 +1,112 @@
> [...]
> +    sophus
> +    cereal
> +    freeglut
> +    glew
> +    libGL
> +    opencv
> +    finalAttrs.pangolin_0_6
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    cli11
    extra-cmake-modules
    pkg-config
    autoPatchelfHook
  ];

  buildInputs = [
    boost
    eigen
    tbb
    fmt
    bzip2
    opengv
    cli11
    magic-enum
    sophus
    cereal
    freeglut
    glew
    libGL
    (opencv.override {
      enableGtk3 = true;
    })
    (pangolin.overrideAttrs {
      version = "0.6";
      src = fetchFromGitHub {
        owner = "stevenlovegrove";
        repo = "Pangolin";
        rev = "86eb4975fc4fc8b5d92148c2e370045ae9bf9f5d";
        sha256 = "sha256-fKteOuOuGMWPZFxOUGCUcjeLXtTUXSGMSs1QfM5qblU=";
      };
      patches = [ ./pangolin-0_6-cstdint.patch ];
    })
  ];
```
