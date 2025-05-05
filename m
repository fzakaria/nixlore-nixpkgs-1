From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuspell: Fix RiscV cross-compile
Date: Mon, 05 May 2025 12:19:25 +0000
Message-ID: <404135.rc2073335855@nixpkgs.nixlore.dev>
In-Reply-To: <404135.patch.a210ac613b3a@nixpkgs.nixlore.dev>
References: <404135@nixpkgs.nixlore.dev> <404135.patch.a210ac613b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404135#discussion_r2073335855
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

Can we not do proper platform checks so we're not just checking a small subset of the platforms unsupported by GHC in all these packages that use pandoc?
