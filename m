From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swig: fix cross-compilation
Date: Sun, 03 Nov 2024 09:16:35 +0000
Message-ID: <353232.rc1826937232@nixpkgs.nixlore.dev>
In-Reply-To: <353232.rc1826886161@nixpkgs.nixlore.dev>
References: <353232@nixpkgs.nixlore.dev> <353232.rc1826886161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353232#discussion_r1826937232
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
> @@ -21,11 +21,13 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    PCRE_CONFIG = "${pcre2.dev}/bin/pcre-config";

`PCRE_CONFIG` does not seem to do anything. It was introduced in https://github.com/NixOS/nixpkgs/commit/f8d83938a757b26802535af14ab1281d369f0fe4#diff-a2ce329463359c12519f5692e51fbc8892ff923c4a646aa865890784a233df52R14.

I propose to remove it.
