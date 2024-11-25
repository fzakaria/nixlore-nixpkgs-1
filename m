From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cbmc: 6.0.1 -> 6.4.0
Date: Mon, 25 Nov 2024 12:40:29 +0000
Message-ID: <355122.rc1856549821@nixpkgs.nixlore.dev>
In-Reply-To: <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
References: <355122@nixpkgs.nixlore.dev> <355122.patch.0d7132079700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355122#discussion_r1856549821
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
> @@ -30,26 +51,46 @@ stdenv.mkDerivation rec {
> [...]
> -    # goto-gcc rely on gcc
> -    substituteInPlace "regression/CMakeLists.txt" \
> -      --replace "add_subdirectory(goto-gcc)" ""
> -  '';
> +  postPatch =
> +    ''
> +      # fix library_check.sh interpreter error
> +      patchShebangs .

We should just patch the file or directory that requires it
