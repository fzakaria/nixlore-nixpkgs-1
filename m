From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 27 Aug 2025 21:33:42 +0000
Message-ID: <368911.rc2305343089@nixpkgs.nixlore.dev>
In-Reply-To: <368911.rc2305320951@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.rc2305320951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2305343089
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  ];
> +
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  buildInputs = [
> +    brotli
> +    perlPackages.FileSlurper
> +    perlPackages.ExtUtilsPkgConfig

Hacky but it kinda works

```diff
--- a/pkgs/development/perl-modules/IOCompressBrotli/default.nix
+++ b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
@@ -34,6 +34,11 @@
     GetoptLong
   ];

+  postInstall = ''
+    substituteInPlace $out/bin/bro-perl \
+      --replace-fail "-I${perlPackages.ExtUtilsPkgConfig}/lib/perl5/site_perl" ""
+  '';
+
   env = {
     NIX_CFLAGS_COMPILE = "-I${brotli.dev}/include";
     NIX_CFLAGS_LINK = "-L${lib.getLib brotli}/lib -lbrotlienc -lbrotlidec -lbrotlicommon";
```
