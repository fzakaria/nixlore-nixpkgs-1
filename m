From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 16:11:42 +0000
Message-ID: <339281.rc1742332580@nixpkgs.nixlore.dev>
In-Reply-To: <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev> <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#discussion_r1742332580
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
> @@ -96,7 +96,8 @@ in stdenv.mkDerivation ({
>  
>      # Packages with git dependencies generate non-default cargo configs, so
>      # always install it rather than trying to write a standard default template.
> -    install -D $CARGO_CONFIG $name/.cargo/config;
> +    install -D $CARGO_CONFIG $name/.cargo/config.toml;

I think this `;` is redundant.
