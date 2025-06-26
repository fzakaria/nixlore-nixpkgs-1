From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fluffychat: 1.27.0 -> 2.0.0
Date: Thu, 26 Jun 2025 09:09:44 +0000
Message-ID: <419632.rc2168589472@nixpkgs.nixlore.dev>
In-Reply-To: <419632.rc2164776220@nixpkgs.nixlore.dev>
References: <419632@nixpkgs.nixlore.dev> <419632.rc2164776220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419632#discussion_r2168589472
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rust-vendor-src.nix b/pkgs/development/compilers/rust/rust-vendor-src.nix
> @@ -0,0 +1,6 @@
> +{ runCommand, rustc }:
> +
> +runCommand "rust-vendor-src" { } ''
> +  tar --strip-components=1 -xzf ${rustc.src}
> +  mv vendor $out

The exact problem here is, https://github.com/famedly/dart-vodozemac/tree/main/rust can be compiled into both a c library and a wasm library. It is then built by `flutter_rust_bindgen_codegen build-web`, which called
```
wasm-pack build -t no-modules -d /build/dart/web/pkg --no-typescript --out-name vodozemac_bindings_dart /build/rust -- -Z build-std=std,panic_abort
```
(See https://logs.ofborg.org/?key=nixos/nixpkgs.419632&attempt_id=a42fef5d-710c-41bb-ba57-413d45619207)
And `-Z build-std=std,panic_abort` rebuilds std which requires `rustPlatform.rustLibSrc`, and the dependencies listed in its `Cargo.lock`. Since this vendor directory should be a superset of `rustLibSrc` dependencies (as it should include all rustc dependencies), I made use of it to avoid trying to fetch the vendor of that `Cargo.lock` again.
