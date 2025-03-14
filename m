From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: when building with js backend, output jsexe directory alongside executable
Date: Fri, 14 Mar 2025 01:54:41 +0000
Message-ID: <383528.rc1994551104@nixpkgs.nixlore.dev>
In-Reply-To: <383528.patch.a6aabc498c45@nixpkgs.nixlore.dev>
References: <383528@nixpkgs.nixlore.dev> <383528.patch.a6aabc498c45@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383528#discussion_r1994551104
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -383,6 +383,14 @@ let
>  
>    intermediatesDir = "share/haskell/${ghc.version}/${pname}-${version}/dist";
>  
> +  # On old ghcjs, the jsexe directories are the output but on the js backend they seem to be treated as intermediates

Not sure this was intended, nor whether `-DGHCJS_BROWSER` is meant to change that behavior
Thoughts @luite  ?
