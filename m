From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pdns: 4.9.1 -> 4.9.2
Date: Sat, 28 Sep 2024 22:39:34 +0000
Message-ID: <345153.rc1779811474@nixpkgs.nixlore.dev>
In-Reply-To: <345153.rc1779730588@nixpkgs.nixlore.dev>
References: <345153@nixpkgs.nixlore.dev> <345153.rc1779730588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345153#discussion_r1779811474
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/pdns/default.nix b/pkgs/servers/dns/pdns/default.nix
> @@ -59,16 +59,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    "--enable-reproducible"
> -    "--enable-tools"
> -    "--enable-ixfrdist"
> -    "--enable-systemd"
> -    "--with-libsodium"
> -    "--with-sqlite3"
> -    "--with-libcrypto=${openssl.dev}"
> +    (lib.enableFeature false "silent-rules")

I think the same, despite being more verbose.
