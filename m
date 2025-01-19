From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libossp_uuid: remove invalid ac_cv_va_copy value; fix darwin
Date: Sun, 19 Jan 2025 15:56:09 +0000
Message-ID: <369649.rc1921584005@nixpkgs.nixlore.dev>
In-Reply-To: <369649.patch.f7d6b1787590@nixpkgs.nixlore.dev>
References: <369649@nixpkgs.nixlore.dev> <369649.patch.f7d6b1787590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369649#discussion_r1921584005
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libossp_uuid/package.nix b/pkgs/by-name/li/libossp_uuid/package.nix
> @@ -13,9 +13,9 @@ stdenv.mkDerivation rec {
>      sha256 = "11a615225baa5f8bb686824423f50e4427acd3f70d394765bdff32801f0fd5b0";
>    };
>  
> -  configureFlags = [
> -    "ac_cv_va_copy=yes"
> -  ] ++ lib.optional stdenv.hostPlatform.isFreeBSD "--with-pic";
> +  configureFlags =
> +    lib.optional (stdenv.buildPlatform != stdenv.hostPlatform) "ac_cv_va_copy=C99"

Let’s just set this unconditionally. From reading `aclocal.m4`, it seems like any compiler that isn’t from the stone age will be `C99` here, and anything that doesn’t support basic C99 won’t get through Nixpkgs bootstrap anyway. Best to avoid cross‐only conditionals when possible.
