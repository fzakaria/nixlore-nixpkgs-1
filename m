From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRustCrate: add support for compiling to wasm32-unknown-unknown
Date: Fri, 14 Jun 2024 22:41:18 +0000
Message-ID: <319153.rc1640415067@nixpkgs.nixlore.dev>
In-Reply-To: <319153.patch.cf5e2c2c9adb@nixpkgs.nixlore.dev>
References: <319153@nixpkgs.nixlore.dev> <319153.patch.cf5e2c2c9adb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319153#discussion_r1640415067
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/default.nix b/pkgs/build-support/rust/build-rust-crate/default.nix
> @@ -16,6 +17,16 @@
>  }:
>  
>  let
> +  # Returns a true if the builder's rustc was built with support for the target.
> +  targetAlreadyIncluded = lib.elem stdenv.hostPlatform.rust.rustcTarget
> +    (lib.splitString "," (lib.removePrefix "--target=" (

Is there a better way to write this?
