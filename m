From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Littlenavmap
Date: Thu, 25 Apr 2024 09:29:16 +0000
Message-ID: <303912.rc1579170728@nixpkgs.nixlore.dev>
In-Reply-To: <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
References: <303912@nixpkgs.nixlore.dev> <303912.patch.dcd4ee4bf968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303912#discussion_r1579170728
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/littlenavmap/package.nix b/pkgs/by-name/li/littlenavmap/package.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    mkdir -p build
> +    cd build
> +    qmake ../littlenavmap.pro CONFIG+="release" QMAKE_CXXFLAGS+=' -Wno-deprecated-copy -Wno-deprecated -Wno-deprecated-declarations'
> +    make -j $(nproc)

```suggestion
    make -j $NIX_BUILD_CORES
```
