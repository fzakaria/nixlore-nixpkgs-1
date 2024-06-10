From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: extensions.sharedLibrary -> extensions.library
Date: Mon, 10 Jun 2024 17:22:55 +0000
Message-ID: <318795.rc1633593305@nixpkgs.nixlore.dev>
In-Reply-To: <318795.patch.ed9df4079d60@nixpkgs.nixlore.dev>
References: <318795@nixpkgs.nixlore.dev> <318795.patch.ed9df4079d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318795#discussion_r1633593305
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/build-crate.nix b/pkgs/build-support/rust/build-rust-crate/build-crate.nix
> @@ -51,7 +51,7 @@
>      # configure & source common build functions
>      LIB_RUSTC_OPTS="${libRustcOpts}"
>      BIN_RUSTC_OPTS="${binRustcOpts}"
> -    LIB_EXT="${stdenv.hostPlatform.extensions.sharedLibrary or ""}"
> +    LIB_EXT="${stdenv.hostPlatform.extensions.library}"

Is dropping the `or ""` deliberate?  It's not mentioned in the commit message.
