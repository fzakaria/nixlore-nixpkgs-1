From: "km-clay" <km-clay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 16:58:02 +0000
Message-ID: <354927.rc1835739776@nixpkgs.nixlore.dev>
In-Reply-To: <354927.rc1835730899@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.rc1835730899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835739776
X-GitHub-Login: km-clay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinyfetch/package.nix b/pkgs/by-name/ti/tinyfetch/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "abrik1";
> +    repo = "tinyfetch";
> +    rev = "c23c22d8af6cf60f15e18c9859623e2faff03dbc";
> +    hash = "sha256-nuC7Xtfg7rf6/IDhUKT2JZD9V0Hl/welNAFDJYJKwmA=";
> +  };
> +
> +  buildPhase = ''

Wasn't able to get it to build with `sourceRoot = "${src.name}/src";`, was throwing this:
```
       error: undefined variable 'src'
       at /home/pagedmov/Nix/nixpkgs/pkgs/by-name/ti/tinyfetch/package.nix:18:19:
           17|
           18|   sourceRoot = "${src.name}/src";
             |                   ^
           19|
```

It builds fine like this, however:
```
  buildPhase = ''
    runHook preBuild
    $CC src/tinyfetch.c -o tinyfetch
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 tinyfetch -t $out/bin
    runHook postInstall
  '';
```

I also changed the revision to use the 0.2 tag rather than the most recent commit.
