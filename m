From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 09:48:09 +0000
Message-ID: <328582.rc1685352109@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685352109
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
> @@ -1,276 +1,527 @@
> [...]
> -                        "--without-bearssl"
> -                        "--without-libidn2"
> -                        "--without-librtmp"
> -                        "--without-nghttp2"
> -                        "--with-ssl=/usr"
> -                        "--with-ca-bundle=${cacert}"
> -                      ];
> +    binutils-unwrapped = linkBS {

```suggestion
    binutils-unwrapped = linkBootstrap {
```
