From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rubyPackages.iconv, v8: fix build with clang 16
Date: Sun, 07 Jan 2024 22:14:29 +0000
Message-ID: <265307.rc1444081843@nixpkgs.nixlore.dev>
In-Reply-To: <265307.rc1444081455@nixpkgs.nixlore.dev>
References: <265307@nixpkgs.nixlore.dev> <265307.rc1444081455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265307#discussion_r1444081843
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -42,6 +42,50 @@ rec {
> [...]
> +        ln -s '${stdenvCxxabi}' "$out"
> +        echo '${stdenvCxxabi}' > "$dev/nix-support/propagated-build-inputs"
> +        ln -s '${lib.getDev llvmCxxabi}/include' "$dev/include"
> +      '';
> +    in
> +    overrideCC stdenv (stdenv.cc.override {
> +      inherit libcxx;
> +      extraPackages = [ cxxabi pkgs.pkgsTargetTarget."llvmPackages_${lib.versions.major llvmLibcxxVersion}".compiler-rt ];

Proposed the change as https://github.com/NixOS/nixpkgs/pull/279463
