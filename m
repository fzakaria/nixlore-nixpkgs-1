From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: Fix RiscV cross-compile
Date: Tue, 06 May 2025 08:38:41 +0000
Message-ID: <404135.rc2074998987@nixpkgs.nixlore.dev>
In-Reply-To: <404135.rc2073335855@nixpkgs.nixlore.dev>
References: <404135@nixpkgs.nixlore.dev> <404135.rc2073335855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404135#discussion_r2074998987
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nuspell/default.nix b/pkgs/development/libraries/nuspell/default.nix
> @@ -7,6 +7,7 @@
>    pkg-config,
>    icu,
>    catch2_3,
> +  enableManpages ? !stdenv.buildPlatform.isRiscV64 && !stdenv.buildPlatform.isLoongArch64,

~It wouldn't be for ghc, it would be for built Haskell packages.~

Actually would need to be both I think.
