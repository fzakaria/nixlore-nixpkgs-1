From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: move to by-name
Date: Fri, 07 Mar 2025 11:25:47 +0000
Message-ID: <386253.rc1984902757@nixpkgs.nixlore.dev>
In-Reply-To: <386253.rc1980006246@nixpkgs.nixlore.dev>
References: <386253@nixpkgs.nixlore.dev> <386253.rc1980006246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386253#discussion_r1984902757
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/diffoscope/package.nix b/pkgs/by-name/di/diffoscope/package.nix
> @@ -278,6 +278,11 @@ python.pkgs.buildPythonApplication rec {
>        # Fails because it fails to determine llvm version
>        "test_item3_deflate_llvm_bitcode"
>      ]
> +    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
> +      # OSError: [Errno 8] Exec format error: 'aapt2'
> +      "test_compare_non_existing"
> +      "test_no_differences"
> +    ]

You are right!
I opened https://github.com/NixOS/nixpkgs/pull/387876
