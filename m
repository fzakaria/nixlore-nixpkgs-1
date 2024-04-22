From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fgqcanvas: Init at 0.1
Date: Mon, 22 Apr 2024 23:13:25 +0000
Message-ID: <303714.rc1575451367@nixpkgs.nixlore.dev>
In-Reply-To: <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
References: <303714@nixpkgs.nixlore.dev> <303714.patch.c34da8426192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303714#discussion_r1575451367
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fg/fgqcanvas/package.nix b/pkgs/by-name/fg/fgqcanvas/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  ];
> +
> +  configurePhase = ''
> +    cd utils/fgqcanvas/
> +    mkdir -p build
> +    cd build
> +    qmake -makefile ../fgcanvas.pro CONFIG+="release" QMAKE_CXXFLAGS+=' -Wno-deprecated-copy -Wno-deprecated -Wno-deprecated-declarations'
> +  '';

```suggestion
    runHook postConfigure
  '';
```
