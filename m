From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: unbreak on x86_64-darwin
Date: Thu, 25 Jan 2024 13:22:17 +0000
Message-ID: <282727.rc1466373454@nixpkgs.nixlore.dev>
In-Reply-To: <282727.rc1466363367@nixpkgs.nixlore.dev>
References: <282727@nixpkgs.nixlore.dev> <282727.rc1466363367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282727#discussion_r1466373454
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/17/libcxx/default.nix b/pkgs/development/compilers/llvm/17/libcxx/default.nix
> @@ -54,6 +54,14 @@ stdenv.mkDerivation rec {
>        hash = "sha256-LNoPg1KCoP8RWxU/AzHR52f4Dww24I9BGQJedMhFxyQ=";
>        relative = "libcxx";
>      })
> +  ] ++ lib.optionals (stdenv.isDarwin && stdenv.isx86_64) [

I don't think this patch is no-op on macOS >=10.13. As @a-n-n-a-l-e-e mentioned, it would be better to modify the patch to not get the extra include if unneeded.
