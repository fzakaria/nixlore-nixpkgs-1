From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build for FreeBSD
Date: Thu, 06 Mar 2025 22:40:01 +0000
Message-ID: <387520.rc1984146947@nixpkgs.nixlore.dev>
In-Reply-To: <387520.rc1983085232@nixpkgs.nixlore.dev>
References: <387520@nixpkgs.nixlore.dev> <387520.rc1983085232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387520#discussion_r1984146947
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nss/generic.nix b/pkgs/development/libraries/nss/generic.nix
> @@ -135,6 +147,14 @@ stdenv.mkDerivation rec {
>      ++ lib.optionals stdenv.hostPlatform.isILP32 [
>        "-DNS_PTR_LE_32=1" # See RNG_RandomUpdate() in drdbg.c
>      ]
> +    ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
> +      "-D_XOPEN_SOURCE=700"
> +      "-D__BSD_VISIBLE"
> +      # uses compiler intrinsics
> +      "-mavx2"

No, there are runtime checks for cpu feature bits.
