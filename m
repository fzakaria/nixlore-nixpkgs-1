From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Wed, 27 Aug 2025 21:33:18 +0000
Message-ID: <368911.rc2305342443@nixpkgs.nixlore.dev>
In-Reply-To: <368911.patch.698994055936@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.patch.698994055936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r2305342443
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  propagatedBuildInputs = with perlPackages; [
> +    FileSlurper
> +    GetoptLong
> +  ];
> +
> +  env = {
> +    NIX_CFLAGS_COMPILE = "-I${brotli.dev}/include";
> +    NIX_CFLAGS_LINK = "-L${lib.getLib brotli}/lib -lbrotlienc -lbrotlidec -lbrotlicommon";

not sure where this is coming from

```
IO-Compress-Brotli> Warning (mostly harmless): No library found for -lbrotlienc-L/nix/store/pc94vsjs6d1d5z0a0ajbcckbjaif4r70-brotli-1.1.0-lib/lib
IO-Compress-Brotli> Warning (mostly harmless): No library found for -lbrotlidec-L/nix/store/pc94vsjs6d1d5z0a0ajbcckbjaif4r70-brotli-1.1.0-lib/lib
```
