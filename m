From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_20: 20.1.4 -> 20.1.5
Date: Sat, 17 May 2025 07:57:32 +0000
Message-ID: <407294.rc2094045688@nixpkgs.nixlore.dev>
In-Reply-To: <407294.patch.bc8ee2f85190@nixpkgs.nixlore.dev>
References: <407294@nixpkgs.nixlore.dev> <407294.patch.bc8ee2f85190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407294#discussion_r2094045688
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
> @@ -294,7 +294,17 @@ stdenv.mkDerivation (
> [...]
> +        lib.optional (lib.versions.major release_version == "20")
> +          # https://github.com/llvm/llvm-project/pull/139822 adds a commit which didn't get backported but is necessary for tests.
> +          (
> +            fetchpatch {
> +              url = "https://github.com/llvm/llvm-project/pull/139822/commits/340d19927571709999c006f13b648d3e632a79fa.patch";
> +              stripLen = 1;
> +              hash = "sha256-CZBTZKzi4cYkZhgTB5oXIo1UdEAArg9I4vR/m0upSRk=";
> +            }

This commit does not exist upstream and is liable to be garbage collected. It was merged as https://github.com/llvm/llvm-project/commit/ff2e8f93f6090965e82d799af43f6dfef52baa66.
