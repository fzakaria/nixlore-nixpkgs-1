From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oatmeal: init at 0.12.3
Date: Sat, 30 Dec 2023 06:06:17 +0000
Message-ID: <277622.rc1438477544@nixpkgs.nixlore.dev>
In-Reply-To: <277622.patch.02ceee1e4b75@nixpkgs.nixlore.dev>
References: <277622@nixpkgs.nixlore.dev> <277622.patch.02ceee1e4b75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277622#discussion_r1438477544
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oa/oatmeal/package.nix b/pkgs/by-name/oa/oatmeal/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  urlMap = {
> +    x86_64-linux = "https://github.com/dustinblackman/oatmeal/releases/download/v0.12.1/oatmeal_0.12.1_linux_amd64.tar.gz";
> +    aarch64-linux = "https://github.com/dustinblackman/oatmeal/releases/download/v0.12.1/oatmeal_0.12.1_linux_arm64.tar.gz";
> +    x86_64-darwin = "https://github.com/dustinblackman/oatmeal/releases/download/v0.12.1/oatmeal_0.12.1_darwin_amd64.tar.gz";
> +    aarch64-darwin = "https://github.com/dustinblackman/oatmeal/releases/download/v0.12.1/oatmeal_0.12.1_darwin_arm64.tar.gz";
> +  };
> +in
> +pkgs.stdenv.mkDerivation {

I see this is a Rust application. Why not use [buildRustPackage](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/rust.section.md#buildrustpackage-compiling-rust-applications-with-cargo-compiling-rust-applications-with-cargo) instead?
