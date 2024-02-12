From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsda-launcher: init at 1.3.1-hotfix
Date: Mon, 12 Feb 2024 22:47:24 +0000
Message-ID: <281250.rc1486886515@nixpkgs.nixlore.dev>
In-Reply-To: <281250.patch.7e7357cb287d@nixpkgs.nixlore.dev>
References: <281250@nixpkgs.nixlore.dev> <281250.patch.7e7357cb287d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281250#discussion_r1486886515
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dsda-launcher/package.nix b/pkgs/by-name/ds/dsda-launcher/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildInputs = [ qt6.qtbase qt6.qtwayland ];
> +
> +  buildPhase = ''
> +    mkdir -p "./dsda-launcher/build"
> +    cd "./dsda-launcher/build"
> +    qmake6 ..
> +    make
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    mkdir -p "./dsda-launcher/build"
    cd "./dsda-launcher/build"
    qmake6 ..
    make
    runHook postBuild
  '';
```
