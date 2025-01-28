From: "ToyVo" <ToyVo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dioxus-cli: 0.6.0 -> 0.6.2
Date: Tue, 28 Jan 2025 02:04:10 +0000
Message-ID: <375874.rc1931424003@nixpkgs.nixlore.dev>
In-Reply-To: <375874.patch.cc2fac109ffc@nixpkgs.nixlore.dev>
References: <375874@nixpkgs.nixlore.dev> <375874.patch.cc2fac109ffc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375874#discussion_r1931424003
X-GitHub-Login: ToyVo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
> @@ -33,11 +36,27 @@ rustPlatform.buildRustPackage rec {
>  
>    OPENSSL_NO_VENDOR = 1;
>  
> +  # wasm-opt-sys build.rs tries to verify C++17 support, but the check appears to be faulty.
> +  postPatch = ''
> +    pushd $cargoDepsCopy/wasm-opt-sys

I think for this release, we either have to patch ourselves, or remove the optimizations buildFeature
```suggestion
  postPatch = ''
    substituteInPlace src/build/bundle.rs \
      --replace-fail 'self.run_wasm_opt(&self.build.exe_dir())?;' 'self.run_wasm_opt(&self.build.wasm_bindgen_out_dir())?;'
      
    pushd $cargoDepsCopy/wasm-opt-sys
```
