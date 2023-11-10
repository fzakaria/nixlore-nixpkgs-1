From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 10 Nov 2023 01:46:33 +0000
Message-ID: <265771.rc1388780020@nixpkgs.nixlore.dev>
In-Reply-To: <265771.rc1388766233@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev> <265771.rc1388766233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#discussion_r1388780020
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dorion/package.nix b/pkgs/by-name/do/dorion/package.nix
> @@ -1,65 +1,176 @@
> [...]
>  
> -  unpackCmd = ''
> -    dpkg -X $curSrc .
> -  '';
> +  shelter = fetchurl {
> +    url = "https://raw.githubusercontent.com/uwu/shelter-builds/ea1db7b8780b56b9dabf65a0ea7bd87a0265907e/shelter.js";
> +    hash = "sha256-pH+zc7ck6rP3F3UQZHTtORYYvEH6HAbI2bJYcKaCFUU=";
> +  };

This is not `binaryNativeCode`, though I suppose we don't have a good source type right now to describe prebuilt/minified typescript

If we need to put something here, I suppose `binaryBytecode` would be closest?

Looking into it, a source build could be done in a separate derivation, but would be prohibitively difficult until we have pnpm-native tooling given its use of pnpm workspaces
