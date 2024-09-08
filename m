From: "Daru-san" <Daru-san@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtscrcpy: init at 2.2.1
Date: Sun, 08 Sep 2024 04:45:59 +0000
Message-ID: <340257.rc1749073245@nixpkgs.nixlore.dev>
In-Reply-To: <340257.rc1748113174@nixpkgs.nixlore.dev>
References: <340257@nixpkgs.nixlore.dev> <340257.rc1748113174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340257#discussion_r1749073245
X-GitHub-Login: Daru-san
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qt/qt-scrcpy/package.nix b/pkgs/by-name/qt/qt-scrcpy/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=sign-compare"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp -r ../output/x64/Release/* $out/bin

I think it should happen automatically, but it seems there is no make install target in the `CmakeLists.txt` file, so the manual route works
