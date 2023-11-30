From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simdutf: init at 4.0.5
Date: Thu, 30 Nov 2023 03:03:53 +0000
Message-ID: <270395.rc1410102513@nixpkgs.nixlore.dev>
In-Reply-To: <270395.rc1410095665@nixpkgs.nixlore.dev>
References: <270395@nixpkgs.nixlore.dev> <270395.rc1410095665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270395#discussion_r1410102513
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simdutf/package.nix b/pkgs/by-name/si/simdutf/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    substituteInPlace tools/CMakeLists.txt --replace "-Wl,--gc-sections" ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +  ];
> +
> +  buildInputs = [

libiconv is also used in linux, but it stemming from the C library(by default in linux), so add it to buildInputs is not necessary but should acceptable

```
/nix/store/w9mn7nhrd36xrsa8pn141ad0azkkhbxa-glibc-iconv-2.38
└── include
   └── iconv.h -> /nix/store/mrgib0s2ayr81xv1q84xsjg8ijybalq3-glibc-2.38-27-dev/include/iconv.h
```
