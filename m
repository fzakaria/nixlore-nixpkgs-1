From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_duplicati:_2.0.7.1_=E2=86=92_2.0.8.1?=
Date: Sun, 08 Sep 2024 10:52:32 +0000
Message-ID: <340085.rc1749183085@nixpkgs.nixlore.dev>
In-Reply-To: <340085.patch.45d49fecefbf@nixpkgs.nixlore.dev>
References: <340085@nixpkgs.nixlore.dev> <340085.patch.45d49fecefbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340085#discussion_r1749183085
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/du/duplicati/package.nix b/pkgs/by-name/du/duplicati/package.nix
> @@ -19,12 +26,18 @@ stdenv.mkDerivation rec {
> [...]
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          sqlite
> +        ]
> +      }
>    '';
>  
>    meta = with lib; {

Please add `sourceProvenance = with sourceTypes; [ binaryBytecode ];`
