From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_8: init at 8.4.1
Date: Tue, 02 Sep 2025 17:02:28 +0000
Message-ID: <400941.rc2316677927@nixpkgs.nixlore.dev>
In-Reply-To: <400941.r3177427690@nixpkgs.nixlore.dev>
References: <400941@nixpkgs.nixlore.dev> <400941.r3177427690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400941#discussion_r2316677927
X-GitHub-Login: emilazy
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

Could you copy the workaround from https://github.com/NixOS/nixpkgs/pull/435110 instead? LLVM 17 is about to be removed. I believe Bazel 9 will solve the problem entirely by removing the vendored Zlib. (I tried to devendor it rather than applying the flag hack, but quickly ran into the experience known as *Bazel hell*. Perhaps you’d have better luck at getting it to use system dependencies, but that’s far from a blocker.)
