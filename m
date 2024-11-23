From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] various: fix build with GCC 14
Date: Sat, 23 Nov 2024 01:05:18 +0000
Message-ID: <357774.rc1854957565@nixpkgs.nixlore.dev>
In-Reply-To: <357774.patch.54601fdd58cc@nixpkgs.nixlore.dev>
References: <357774@nixpkgs.nixlore.dev> <357774.patch.54601fdd58cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357774#discussion_r1854957565
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/shapely/default.nix b/pkgs/development/python-modules/shapely/default.nix
> @@ -26,6 +27,14 @@ buildPythonPackage rec {
>      hash = "sha256-mX9hWbFIQFnsI5ysqlNGf9i1Vk2r4YbNhKwpRGY7C/Y=";
>    };
>  
> +  patches = [
> +    # fixes build error with GCC 14
> +    (fetchpatch2 {

Should use `fetchpatch` here as we don’t need renames and `?full_index=1` is not used in the URL.
