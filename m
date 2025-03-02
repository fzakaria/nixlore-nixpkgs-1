From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scheme48: 1.9.2 -> 1.9.3
Date: Sun, 02 Mar 2025 16:56:17 +0000
Message-ID: <383638.rc1976671313@nixpkgs.nixlore.dev>
In-Reply-To: <383638.patch.d9a4f533e8b7@nixpkgs.nixlore.dev>
References: <383638@nixpkgs.nixlore.dev> <383638.patch.d9a4f533e8b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383638#discussion_r1976671313
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scheme48/package.nix b/pkgs/by-name/sc/scheme48/package.nix
> @@ -27,6 +27,14 @@ stdenv.mkDerivation rec {
> [...]
>    };
>  
> +  # Don't build or install documentation, which depends on pdflatex,
> +  # tex2page, and probably other things for which there is no nixpkgs
> +  # derivation available
> +  buildPhase = ''
> +    make vm image libscheme48 script-interpreter go
> +  '';

```suggestion
  buildPhase = ''
    runHook preBuild
    make vm image libscheme48 script-interpreter go
    runHook postBuild
  '';
```
