From: "sodiboo" <sodiboo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sharkey wip (dont merge yet)
Date: Tue, 28 May 2024 16:01:36 +0000
Message-ID: <296697.rc1617558163@nixpkgs.nixlore.dev>
In-Reply-To: <296697.rc1617555241@nixpkgs.nixlore.dev>
References: <296697@nixpkgs.nixlore.dev> <296697.rc1617555241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296697#discussion_r1617558163
X-GitHub-Login: sodiboo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/sharkey/package.nix b/pkgs/by-name/sh/sharkey/package.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +  installPhase =
> +    let
> +      libPath = lib.makeLibraryPath ([
> +        jemalloc
> +        ffmpeg-headless
> +        stdenv.cc.cc.lib
> +      ]);

```suggestion
      ]);
      
      binPath = lib.makeBinPath [
        bash
        nodePackages.pnpm
      ];
```
