From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiftool: add missing dependencies
Date: Tue, 28 Jan 2025 21:10:25 +0000
Message-ID: <368911.rc1932862222@nixpkgs.nixlore.dev>
In-Reply-To: <368911.patch.698994055936@nixpkgs.nixlore.dev>
References: <368911@nixpkgs.nixlore.dev> <368911.patch.698994055936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368911#discussion_r1932862222
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/perl-modules/IOCompressBrotli/default.nix b/pkgs/development/perl-modules/IOCompressBrotli/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  propagatedBuildInputs = with perlPackages; [
> +    FileSlurper
> +    GetoptLong
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-I${brotli.dev}/include";
> +
> +  NIX_CFLAGS_LINK = "-L${lib.getLib brotli}/lib -lbrotlienc -lbrotlidec -lbrotlicommon";

```suggestion
  env = {
    NIX_CFLAGS_COMPILE = "-I${brotli.dev}/include";
    NIX_CFLAGS_LINK = "-L${lib.getLib brotli}/lib -lbrotlienc -lbrotlidec -lbrotlicommon";
  };
```
