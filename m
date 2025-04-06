From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sstp: fix server certificate verification
Date: Sun, 06 Apr 2025 03:40:28 +0000
Message-ID: <395241.rc2030027031@nixpkgs.nixlore.dev>
In-Reply-To: <395241.patch.c886ff845605@nixpkgs.nixlore.dev>
References: <395241@nixpkgs.nixlore.dev> <395241.patch.c886ff845605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395241#discussion_r2030027031
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sstp/package.nix b/pkgs/by-name/ss/sstp/package.nix
> @@ -34,14 +36,20 @@ stdenv.mkDerivation {
> [...]
>      libevent
>      openssl
>      ppp
> +    cacert
>    ];
>  
> +  postInstall = ''
> +    wrapProgram $out/sbin/sstpc --add-flags "--ca-cert ${cacert}/etc/ssl/certs/ca-bundle.crt"

```suggestion
    wrapProgram $out/bin/sstpc --add-flags "--ca-cert ${cacert}/etc/ssl/certs/ca-bundle.crt"
```
Nix doesn't use `sbin` at all. In fact, every time a program generates files in `sbin`, they're copied to `bin` and `sbin` becomes a symbolic link to `bin`.

This is because we do not follow the Filesystem Hierarchy Standard: under that standard, binaries in `sbin` are either SUID binaries or are only meant to be ran as the `root` user. Since everything in the `/nix/store` can only have `444` or `555` permissions, this doesn't apply to us.
