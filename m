From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: limit platform support
Date: Wed, 22 May 2024 15:12:36 +0000
Message-ID: <313665.rc1610185912@nixpkgs.nixlore.dev>
In-Reply-To: <313665.patch.b3f2b745c4e8@nixpkgs.nixlore.dev>
References: <313665@nixpkgs.nixlore.dev> <313665.patch.b3f2b745c4e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313665#discussion_r1610185912
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
> @@ -150,10 +150,11 @@ buildPythonPackage rec {
> [...]
>      description = "The AI-native open-source embedding database";
> -    mainProgram = "chroma";
>      homepage = "https://github.com/chroma-core/chroma";
>      changelog = "https://github.com/chroma-core/chroma/releases/tag/${version}";
>      license = licenses.asl20;
>      maintainers = with maintainers; [ fab ];
> +    mainProgram = "chroma";
> +    platforms = !platforms.aarch64-linux;

```suggestion
    broken = stdenv.isLinux && stdenv.isAarch64;
```
