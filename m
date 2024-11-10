From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tinyfetch: init at 0.2
Date: Sun, 10 Nov 2024 16:10:31 +0000
Message-ID: <354927.rc1835730899@nixpkgs.nixlore.dev>
In-Reply-To: <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
References: <354927@nixpkgs.nixlore.dev> <354927.patch.cbab3526ee38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354927#discussion_r1835730899
X-GitHub-Login: Aleksanaa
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

Remove this and change to:

```
  sourceRoot = "${src.name}/src";

  buildPhase = ''
    runHook preBuild
    $CC tinyfetch.c -o tinyfetch
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 tinyfetch -t $out/bin
    runHook postInstall
  '';
```
