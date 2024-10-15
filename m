From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heimdal: fix darwin build
Date: Tue, 15 Oct 2024 15:42:54 +0000
Message-ID: <348370.rc1801469075@nixpkgs.nixlore.dev>
In-Reply-To: <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
References: <348370@nixpkgs.nixlore.dev> <348370.patch.cc0f98cca793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348370#discussion_r1801469075
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kerberos/heimdal.nix b/pkgs/development/libraries/kerberos/heimdal.nix
> @@ -79,6 +81,8 @@ stdenv.mkDerivation {
>      ++ lib.optionals (withOpenSSL) [ openssl ]
>      ++ lib.optionals (withSQLite3) [ sqlite ];
>  
> +  NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-lresolv";

This results in all binaries linking to the library. This may not be what we want?

```
$ otool -L /etc/profiles/per-user/ihrachys/bin/kinit
...
/nix/store/d0d4qn48b5wdb2368vgm9j93sq9ssblw-libresolv-64/lib/libresolv.9.dylib (compatibility version 1.0.0, current version 1.0.0)
```
