From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-leptos: 0.2.28 -> 0.2.35
Date: Mon, 02 Jun 2025 21:24:21 +0000
Message-ID: <409736.rc2122186248@nixpkgs.nixlore.dev>
In-Reply-To: <409736@nixpkgs.nixlore.dev>
References: <409736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409736#discussion_r2122186248
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-leptos/no-vendored-openssl.patch b/pkgs/by-name/ca/cargo-leptos/no-vendored-openssl.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/Cargo.toml
> ++++ b/Cargo.toml
> +@@ -56,7 +56,7 @@ base64ct = { version = "1.7.3", features = ["alloc"] }
> + swc = "23.0"
> + swc_common = "9.0"
> + shlex = "1.3"
> +-cargo-generate = { version = "0.23.3", features = ["vendored-openssl"] }
> ++cargo-generate = "0.23.3"

We don't have to patch this, simply setting `env.OPENSSL_NO_VENDOR = 1;` is enough.
