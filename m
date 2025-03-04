From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: move to by-name
Date: Tue, 04 Mar 2025 18:34:15 +0000
Message-ID: <386253.rc1980006246@nixpkgs.nixlore.dev>
In-Reply-To: <386253.patch.caa398587f5e@nixpkgs.nixlore.dev>
References: <386253@nixpkgs.nixlore.dev> <386253.patch.caa398587f5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386253#discussion_r1980006246
X-GitHub-Login: SuperSandro2000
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

That sounds more like https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/aa/aapt/package.nix#L54 is wrong and should x86_64 only
