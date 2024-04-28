From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opensplat: init at 1.1.2
Date: Sun, 28 Apr 2024 03:16:27 +0000
Message-ID: <305300.rc1582004265@nixpkgs.nixlore.dev>
In-Reply-To: <305300.rc1573554717@nixpkgs.nixlore.dev>
References: <305300@nixpkgs.nixlore.dev> <305300.rc1573554717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305300#discussion_r1582004265
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opensplat/package.nix b/pkgs/by-name/op/opensplat/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +let
> +  version = "1.1.2";
> +  torch = python3.pkgs.torch.override { inherit cudaSupport; };
> +  # Using a normal stdenv with cuda torch gives
> +  # ld: /nix/store/k1l7y96gv0nc685cg7i3g43i4icmddzk-python3.11-torch-2.2.1-lib/lib/libc10.so: undefined reference to `std::ios_base_library_init()@GLIBCXX_3.4.32'
> +  mkDerivation = (if cudaSupport then gcc12Stdenv else stdenv).mkDerivation;
> +in
> +mkDerivation {

I replaced `gcc12Stdenv` for `cudaPackages.backendStdenv`. Not setting the stdenv externally seems to be the normal way of doing things when using `backendStdenv`.
```diff
-  stdenv' = if cudaSupport then gcc12Stdenv else stdenv;
+  stdenv' = if cudaSupport then cudaPackages.backendStdenv else stdenv;
```
