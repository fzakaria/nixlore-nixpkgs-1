From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rustc: add a compiler wrapper
Date: Thu, 16 Nov 2023 22:40:32 +0000
Message-ID: <267876.rc1396452064@nixpkgs.nixlore.dev>
In-Reply-To: <267876.patch.e8251fa5ac98@nixpkgs.nixlore.dev>
References: <267876@nixpkgs.nixlore.dev> <267876.patch.e8251fa5ac98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267876#discussion_r1396452064
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/rustc-wrapper/default.nix b/pkgs/build-support/rust/rustc-wrapper/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  env = {
> +    prog = "${rustc}/bin/rustc";
> +    sysroot = lib.optionalString (sysroot != null) "--sysroot ${sysroot}";
> +  };
> +
> +  passthru = {
> +    inherit (rustc) pname version src llvm llvmPackages;
> +    unwrapped = rustc;

BTW thank you for calling this `unwrapped` instead of `rustc`.

The `stdenv.cc.cc` naming is probably a mistake, but it's used everywhere :frown:
