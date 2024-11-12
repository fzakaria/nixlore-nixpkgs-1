From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] megasync: 4.9.1.0 -> 5.6.1.0
Date: Tue, 12 Nov 2024 16:48:37 +0000
Message-ID: <352162.rc1838446226@nixpkgs.nixlore.dev>
In-Reply-To: <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
References: <352162@nixpkgs.nixlore.dev> <352162.patch.b0ad8eafb04b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352162#discussion_r1838446226
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/megasync/default.nix b/pkgs/applications/misc/megasync/default.nix
> @@ -81,46 +97,20 @@ mkDerivation rec {
> [...]
> -    "--without-termcap"
> -    "--with-sodium"
> -    "--with-sqlite"
> -    "--with-zlib"
> +  cmakeFlags = [
> +    "-DCMAKE_MODULE_PATH:PATH=${src}/src/MEGASync/mega/contrib/cmake/modules/packages"
> +    "-Wno-dev"
> +    "-DUSE_PDFIUM=FALSE" # PDFIUM is not in nixpkgs

```suggestion
    (lib.cmakeBool "USE_PDFIUM" false) # PDFIUM is not in nixpkgs
```
