From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] idmail: init at 1.0.1
Date: Tue, 18 Feb 2025 19:16:37 +0000
Message-ID: <382928.rc1960413221@nixpkgs.nixlore.dev>
In-Reply-To: <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
References: <382928@nixpkgs.nixlore.dev> <382928.patch.2484fd54d1df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382928#discussion_r1960413221
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/id/idmail/package.nix b/pkgs/by-name/id/idmail/package.nix
> @@ -0,0 +1,75 @@
> [...]
> +  RUSTC_BOOTSTRAP = 1;
> +  RUSTFLAGS = "--cfg=web_sys_unstable_apis";
> +
> +  nativeBuildInputs = [
> +    wasm-bindgen-cli_0_2_100
> +    binaryen
> +    cargo-leptos
> +    lld

can we use `rustc.llvmPackages.lld` to keep it in sync with the rust llvm version?
