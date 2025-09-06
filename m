From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Sat, 06 Sep 2025 10:34:49 +0000
Message-ID: <400941.rc2326855246@nixpkgs.nixlore.dev>
In-Reply-To: <400941.rc2316677927@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.rc2316677927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2326855246
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6581,6 +6581,11 @@ with pkgs;
>      bazel_self = bazel_7;
>    };
>  
> +  bazel_8 = callPackage ../by-name/ba/bazel_8/package.nix {
> +    # https://github.com/bazelbuild/bazel/issues/25124
> +    stdenv = if stdenv.cc.isClang then llvmPackages_17.stdenv else stdenv;

Turns out it's even better, 8.4.0 works without any workarounds, removed the overrides now
