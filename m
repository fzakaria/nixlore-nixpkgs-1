From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/build-support/rust: fix warning "`build/.cargo/config` is deprecated"
Date: Tue, 03 Sep 2024 16:11:34 +0000
Message-ID: <339281.rc1742332408@nixpkgs.nixlore.dev>
In-Reply-To: <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
References: <339281@nixpkgs.nixlore.dev> <339281.patch.f633cc416e30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339281#discussion_r1742332408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/import-cargo-lock.nix b/pkgs/build-support/rust/import-cargo-lock.nix
> @@ -240,7 +240,8 @@ EOF
>      declare -A keysSeen
> 
>      for registry in ${toString (builtins.attrNames extraRegistries)}; do
> -      cat >> $out/.cargo/config <<EOF
> +      cat >> $out/.cargo/config.toml <<EOF
> +      ln -s .cargo/config.toml .cargo/config

I think this may fail if it is run multiple times. Can we do the `ln` in only one place instead?
