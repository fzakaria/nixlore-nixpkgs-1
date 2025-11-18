From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groestlcoin: 28.0 -> 29.0
Date: Tue, 18 Nov 2025 23:19:00 +0000
Message-ID: <404353.rc2539921280@nixpkgs.nixlore.dev>
In-Reply-To: <404353.patch.c9388a0938e8@nixpkgs.nixlore.dev>
References: <404353@nixpkgs.nixlore.dev> <404353.patch.c9388a0938e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404353#discussion_r2539921280
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/groestlcoin/default.nix b/pkgs/applications/blockchains/groestlcoin/default.nix
> @@ -89,16 +87,16 @@ stdenv.mkDerivation rec {
> [...]
> -    "--with-boost-libdir=${boost.out}/lib"
> -    "--disable-bench"
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_BENCH" false)
> +    (lib.cmakeBool "WITH_ZMQ" true)
> +    (lib.cmakeBool "WITH_USDT" (stdenv.hostPlatform.isLinux))
>    ]
>    ++ lib.optionals (!withWallet) [

```suggestion
    (lib.cmakeBool "ENABLE_WALLET" (!withWallet))
    (lib.cmakeBool "BUILD_GUI" (!withGui))
  ]
```
