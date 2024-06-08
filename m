From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: addressing a series of issues encountered while using Rust's self-contained `ld.lld`
Date: Sat, 08 Jun 2024 09:17:14 +0000
Message-ID: <314268.rc1631988578@nixpkgs.nixlore.dev>
In-Reply-To: <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
References: <314268@nixpkgs.nixlore.dev> <314268.patch.198d71292ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314268#discussion_r1631988578
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
> @@ -96,8 +101,23 @@ rustPlatform.buildRustPackage rec {
> [...]
> +    substituteAll ${../../../../../pkgs/build-support/bintools-wrapper/ld-wrapper.sh} $out/nix-support/ld-wrapper.sh
> +    chmod +x $out/nix-support/ld-wrapper.sh
>    '';
>  
> +  env = lib.optionalAttrs (pname == "rustup") {
> +    inherit (stdenv.cc.bintools) expandResponseParams shell suffixSalt wrapperName coreutils_bin;
> +    hardening_unsupported_flags = "";
> +  };

I wonder if we could make a better regression test here, given the growing complexity of machinery that gets added here? If we cannot make it pure, even a self-contained test script would be nice i.e. based on the example project that you already provided.
