From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Thu, 18 Apr 2024 04:59:39 +0000
Message-ID: <289587.rc1569975335@nixpkgs.nixlore.dev>
In-Reply-To: <289587.patch.afac434fc522@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev> <289587.patch.afac434fc522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#discussion_r1569975335
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/bolt/default.nix b/pkgs/development/compilers/llvm/common/bolt/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bolt";
> +  inherit version;
> +
> +  # Blank llvm dir just so relative path works
> +  src = runCommand "llvm-src-${version}" { } ''

Please use the `src` derivation naming convention we use which is `"${pname}-src-${version}"`.
