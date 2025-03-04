From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redwax-tool: 0.9.1 -> 0.9.9
Date: Tue, 04 Mar 2025 14:01:52 +0000
Message-ID: <386995.rc1979514597@nixpkgs.nixlore.dev>
In-Reply-To: <386995.patch.77f063379068@nixpkgs.nixlore.dev>
References: <386995@nixpkgs.nixlore.dev> <386995.patch.77f063379068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386995#discussion_r1979514597
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/redwax-tool/package.nix b/pkgs/by-name/re/redwax-tool/package.nix
> @@ -1,19 +1,19 @@
> [...]
> +  src = fetchurl {
> +    url = "https://archive.redwax.eu/dist/rt/redwax-tool-${version}/redwax-tool-${version}.tar.gz";
> +    hash = "sha256-gA9YWR3v66lSn4KkwG49l7V4/HUTrBXXl1uDCLr1tu8=";
>    };
>  
>    nativeBuildInputs = [ autoreconfHook pkg-config txt2man which ];
> -  buildInputs = [ openssl apr aprutil ];
> +  buildInputs = [ openssl nss p11-kit libical ldns unbound apr aprutil ];

The configure script does not find nss, p11-kit.
```
checking for NSS_Initialize... no
checking for p11_kit_modules_load_and_initialize... no
```
Most likely you need to adjust the `configureFlags`.
