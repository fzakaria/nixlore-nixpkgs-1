From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tulip: fix build
Date: Fri, 08 Nov 2024 08:50:41 +0000
Message-ID: <354236.rc1833952802@nixpkgs.nixlore.dev>
In-Reply-To: <354236.patch.27c93e95f9a8@nixpkgs.nixlore.dev>
References: <354236@nixpkgs.nixlore.dev> <354236.patch.27c93e95f9a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354236#discussion_r1833952802
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/tulip/default.nix b/pkgs/applications/science/misc/tulip/default.nix
> @@ -11,21 +25,37 @@ stdenv.mkDerivation rec {
> [...]
> -    # fatal error: 'Python.h' file not found
> -    "-I${python3}/include/${python3.libPrefix}"
> -    # error: format string is not a string literal (potentially insecure)
> -    "-Wno-format-security"
> -  ]);
> +  env.NIX_CFLAGS_COMPILE =
> +    # error: invalid conversion from 'unsigned char*' to 'char*'
> +    "-fpermissive"

```suggestion
    "-fpermissive "
```
