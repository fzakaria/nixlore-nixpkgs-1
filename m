From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix darwin build
Date: Wed, 15 May 2024 09:23:51 +0000
Message-ID: <311148.rc1601290380@nixpkgs.nixlore.dev>
In-Reply-To: <311148.patch.c690f5a7776f@nixpkgs.nixlore.dev>
References: <311148@nixpkgs.nixlore.dev> <311148.patch.c690f5a7776f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311148#discussion_r1601290380
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neverest/package.nix b/pkgs/by-name/ne/neverest/package.nix
> @@ -34,7 +34,43 @@ rustPlatform.buildRustPackage rec {
>      ++ lib.optional (installManPages || installShellCompletions) installShellFiles;
>  
>    buildInputs = [ ]
> -    ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ AppKit Cocoa Security ])
> +  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk_11_0.frameworks; [

What is the impact of selecting apple sdk 11 versus the default one?
