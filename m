From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Sat, 30 Mar 2024 23:43:55 +0000
Message-ID: <298388.rc1545512477@nixpkgs.nixlore.dev>
In-Reply-To: <298388.patch.f4f68f4f6bb8@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev> <298388.patch.f4f68f4f6bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#discussion_r1545512477
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/tensile/default.nix b/pkgs/development/rocm-modules/6/tensile/default.nix
> @@ -34,6 +35,19 @@ buildPythonPackage rec {
> [...]
> +    (fetchpatch {
> +      name = "Extend-Tensile-HIP-ISA-compatibility.patch";
> +      url = "https://github.com/GZGavinZhao/Tensile/commit/855cb15839849addb0816a6dde45772034a3e41f.patch";
> +      hash = "sha256-d+fVf/vz+sxGqJ96vuxe0jRMgbC5K6j5FQ5SJ1e3Sl8=";
> +    })
> +    (fetchpatch {
> +      name = "Don-t-copy-file-twice-in-copyStaticFiles.patch";
> +      url = "https://github.com/GZGavinZhao/Tensile/commit/9e14d5a00a096bddac605910a0e4dfb4c35bb0d5.patch";

What is the purpose of this change?
Did you create this specifically for nixpkgs to make the `rocblas` build work more nicely?
