From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] FreeBSD stdenv: re-init
Date: Sat, 20 Jul 2024 09:47:51 +0000
Message-ID: <328582.rc1685352068@nixpkgs.nixlore.dev>
In-Reply-To: <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
References: <328582@nixpkgs.nixlore.dev> <328582.patch.3cf427ebe33c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328582#discussion_r1685352068
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
> @@ -1,276 +1,527 @@
> [...]
> -      url = "https://ftp.gnu.org/gnu/${name}/${name}-${ver}.tar.xz";
> -      sha256 = "0cznxw73fzv1n3nj2zsq6nf73rvsbxndp444xkpahdqvlzz0r6zp";
> -      configureArgs = [ "--disable-nls"
> -                        "--without-libintl-prefix"
> -                        "--without-libiconv-prefix"
> -                      ];
> +    bzip2 = linkBS { paths = [ "bin/bzip2" ]; };
> +    xz = linkBS {

```suggestion
    bzip2 = linkBootstrap { paths = [ "bin/bzip2" ]; };
    xz = linkBootstrap {
```
