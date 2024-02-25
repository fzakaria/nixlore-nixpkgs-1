From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ton: 2023.10 -> 2024.01
Date: Sun, 25 Feb 2024 09:20:04 +0000
Message-ID: <291241.rc1501779252@nixpkgs.nixlore.dev>
In-Reply-To: <291241.patch.8f4e78e85df4@nixpkgs.nixlore.dev>
References: <291241@nixpkgs.nixlore.dev> <291241.patch.8f4e78e85df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291241#discussion_r1501779252
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ton/default.nix b/pkgs/applications/blockchains/ton/default.nix
> @@ -35,8 +37,10 @@ stdenv.mkDerivation rec {
> [...]
>      gperf
>      libmicrohttpd
> +    libsodium
>      openssl
>      readline
> +    secp256k1
>      zlib
>    ];

Seems broken on darwin
```
error: aligned allocation function of type 'void *(std::size_t, std::align_val_t)' is only available on macOS 10.13 or newer
```
Adding `broken = stdenv.isDarwin;` should be good enough for now
