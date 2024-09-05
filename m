From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo,clippy,rustc,rustfmt: 1.80.1 -> 1.81.0
Date: Thu, 05 Sep 2024 17:17:34 +0000
Message-ID: <339854.rc1745907079@nixpkgs.nixlore.dev>
In-Reply-To: <339854.patch.49e1abe53938@nixpkgs.nixlore.dev>
References: <339854@nixpkgs.nixlore.dev> <339854.patch.49e1abe53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339854#discussion_r1745907079
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -109,6 +109,9 @@ in stdenv.mkDerivation (finalAttrs: {
>      "--tools=rustc,rustdoc,rust-analyzer-proc-macro-srv"
>      "--enable-rpath"
>      "--enable-vendor"
> +    # For Nixpkgs it makes more sense to use stdenv's linker than
> +    # letting rustc build its own.
> +    "--disable-lld"

Maybe this is worth splitting into a different commit/what made you change this with this bump?
