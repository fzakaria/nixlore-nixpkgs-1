From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Depthaiv3 alpha15
Date: Thu, 22 May 2025 22:08:01 +0000
Message-ID: <402019.rc2103463708@nixpkgs.nixlore.dev>
In-Reply-To: <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
References: <402019@nixpkgs.nixlore.dev> <402019.patch.4d51025664ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402019#discussion_r2103463708
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanorpc/package.nix b/pkgs/by-name/na/nanorpc/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +  #buildInputs = [ boost186 openssl ];
> +  buildInputs = [ ];
> +
> +  cmakeFlags = [
> +    "-DBUILD_EXAMPLES=OFF" # Disable examples by default
> +    "-DBUILD_TESTS=OFF" # Disable tests by default
> +    "-DNANORPC_PURE_CORE=ON" # Skip Boost
> +    "-DNANORPC_WITH_SSL=OFF" # Skip OpenSSL

Could you add a comment explaining why these build options are used?

Also, consider using `lib.cmakeBool`
