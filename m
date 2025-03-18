From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: fix build for FreeBSD
Date: Tue, 18 Mar 2025 14:53:54 +0000
Message-ID: <387520.rc2001252747@nixpkgs.nixlore.dev>
In-Reply-To: <387520.rc1983085232@nixpkgs.nixlore.dev>
References: <387520@nixpkgs.nixlore.dev> <387520.rc1983085232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387520#discussion_r2001252747
X-GitHub-Login: Ericson2314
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

We should put that in as part of the comment
