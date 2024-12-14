From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Add GnuPG 2.5.2
Date: Sat, 14 Dec 2024 20:45:02 +0000
Message-ID: <365221.rc1885383942@nixpkgs.nixlore.dev>
In-Reply-To: <365221.patch.35ed161b3b81@nixpkgs.nixlore.dev>
References: <365221@nixpkgs.nixlore.dev> <365221.patch.35ed161b3b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365221#discussion_r1885383942
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnupg_2_5/package.nix b/pkgs/by-name/gn/gnupg_2_5/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +  withTpm2Tss ? !stdenv.hostPlatform.isDarwin && !enableMinimal,
> +  tpm2-tss,
> +  nixosTests,
> +}:
> +
> +assert guiSupport -> !enableMinimal;
> +let
> +  libassuan = libassuan_3;

see https://github.com/NixOS/nixpkgs/pull/364132
