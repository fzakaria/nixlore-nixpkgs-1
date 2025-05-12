From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libchewing: 0.6.0 -> 0.9.1
Date: Mon, 12 May 2025 17:54:30 +0000
Message-ID: <403791.rc2085173805@nixpkgs.nixlore.dev>
In-Reply-To: <403791.patch.16c816d534ee@nixpkgs.nixlore.dev>
References: <403791@nixpkgs.nixlore.dev> <403791.patch.16c816d534ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403791#discussion_r2085173805
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libchewing/package.nix b/pkgs/by-name/li/libchewing/package.nix
> @@ -4,31 +4,52 @@
> [...]
> +    hash = "sha256-5aeAsvTiUMTm+ibNfJI57rzSUpJB7luhA/aWmTcnBj4=";
>    };
>  
> -  buildInputs = [ sqlite ];
> +  # ld: unknown option: -version-script
> +  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +    substituteInPlace CMakeLists.txt \
> +      --replace-fail "if(CMAKE_C_COMPILER_ID MATCHES GNU|^Clang)" "if((CMAKE_C_COMPILER_ID MATCHES GNU|^Clang) AND NOT APPLE)"

Such condition guards four operations in the upstream `CMakeList.txt`. It might be worth investigating which of them causes the build failure on Darwin and replace the very line.

Nevertheless, I'll merge it first considering the result builds on both Linux and Darwin.
