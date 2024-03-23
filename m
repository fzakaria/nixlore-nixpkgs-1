From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.py65: 1.1.0 -> 1.2.0, clean up
Date: Sat, 23 Mar 2024 00:02:37 +0000
Message-ID: <279148.rc1536421239@nixpkgs.nixlore.dev>
In-Reply-To: <279148.patch.d7942b4ebde3@nixpkgs.nixlore.dev>
References: <279148@nixpkgs.nixlore.dev> <279148.patch.d7942b4ebde3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279148#discussion_r1536421239
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py65/default.nix b/pkgs/development/python-modules/py65/default.nix
> @@ -20,21 +18,24 @@ buildPythonPackage rec {
> [...]
> -          --replace "test_argv_combination_rom_mpu" "dont_test_argv_combination_rom_mpu"
> +        --replace-fail "test_argv_rom" "dont_test_argv_rom" \
> +        --replace-fail "test_argv_combination_rom_mpu" "dont_test_argv_combination_rom_mpu"
>    '';
>  
> +  build-system = [ setuptools ];
> +
>    meta = {

Usually I put 
- homepage
- description
- longDescription
- everything else in ASCIIbetical
