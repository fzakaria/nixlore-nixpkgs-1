From: "xzfc" <xzfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] walksnail-osd-tool: init at 0.3.0
Date: Sun, 12 May 2024 21:23:32 +0000
Message-ID: <310812.rc1597717372@nixpkgs.nixlore.dev>
In-Reply-To: <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
References: <310812@nixpkgs.nixlore.dev> <310812.patch.e484b5b5d4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310812#discussion_r1597717372
X-GitHub-Login: xzfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/walksnail-osd-tool/make-build-reproducible.patch b/pkgs/by-name/wa/walksnail-osd-tool/make-build-reproducible.patch
> @@ -0,0 +1,35 @@
> [...]
> +     println!("cargo:rerun-if-changed=./src");
> +
> +-    // Save details from build environment so they can be included in the binary
> +-    vergen(Config::default()).unwrap();
> ++    println!("cargo:rustc-env=VERGEN_CARGO_TARGET_TRIPLE=x86_64-unknown-linux-gnu");
> ++    println!("cargo:rustc-env=VERGEN_RUSTC_SEMVER=nixos-unstable-latest");
> ++    println!("cargo:rustc-env=GIT_VERSION=v0.3.0");
> ++    println!("cargo:rustc-env=GIT_COMMIT_HASH=1044026bab773386fe96e20b544f60ad73d24e3f");

Put these variables into `env`, like `OPENSSL_NO_VENDOR`. Hardcoding version and hashes would break automated updating scripts. `VERGEN_CARGO_TARGET_TRIPLE` should not be tied to a particular architecture (x86_64).

Also, does it need each of these variables at all?
