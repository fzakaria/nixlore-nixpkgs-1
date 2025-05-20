From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msedit: init at 1.2.0
Date: Tue, 20 May 2025 15:05:00 +0000
Message-ID: <409075.rc2098224444@nixpkgs.nixlore.dev>
In-Reply-To: <409075@nixpkgs.nixlore.dev>
References: <409075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409075#discussion_r2098224444
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ms/ms-edit/package.nix b/pkgs/by-name/ms/ms-edit/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-5GUAHa0/7k4uVNWEjn0hd1YvkRnUk6AdxTQhw5z95BY=";
> +  };
> +
> +  useFetchCargoVendor = true;
> +  cargoHash = "sha256-DEzjfrXSmum/GJdYanaRDKxG4+eNPWf5echLhStxcIg=";
> +  # Requires nightly features
> +  env.RUSTC_BOOTSTRAP = 1;

TIL (not a review, just a comment of appreciation). I assumed nightly was a hard requirement, but if this combined with Rust 1.87 makes it build, that's all the better!

> Setting RUSTC_BOOTSTRAP=1 instructs rustc to enable this for all crates. Setting RUSTC_BOOTSTRAP=crate_name instructs rustc to only apply this to crates named crate_name. Setting RUSTC_BOOTSTRAP=-1 instructs rustc to act as if it is a stable compiler, even on the nightly release channel. Cargo disallows setting cargo::rustc-env=RUSTC_BOOTSTRAP in build scripts. Build systems can limit the features they enable with [-Z allow-features=feature1,feature2](https://doc.rust-lang.org/nightly/unstable-book/compiler-flags/allow-features.html). Crates can fully opt out of unstable features by using [#![forbid(unstable_features)]](https://doc.rust-lang.org/nightly/rustc/lints/listing/allowed-by-default.html#unstable-features) at the crate root (or any other way of enabling lints, such as -F unstable-features).

I wonder what other packages officially depending on Rust nightly could be brought to nixpkgs this way.
