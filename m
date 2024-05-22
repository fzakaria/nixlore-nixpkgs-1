From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequoia-wot: init at 0.11.0
Date: Wed, 22 May 2024 13:46:18 +0000
Message-ID: <313490.rc1609994700@nixpkgs.nixlore.dev>
In-Reply-To: <313490.rc1609851266@nixpkgs.nixlore.dev>
References: <313490@nixpkgs.nixlore.dev> <313490.rc1609851266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313490#discussion_r1609994700
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sequoia-wot/package.nix b/pkgs/by-name/se/sequoia-wot/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ./02-cargo-toml.patch
> +  ];
> +
> +  cargoHash = "sha256-ZPVvRulCXG81eTuL2oettUrrFWEmZk8VzD9YB+P+wVc=";
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    rustPlatform.bindgenHook

> > So did you manage to use this env var to find the man pages and shell completion files?
> 
> cargo only set it during building, we can't get it. Upstream [rust-lang/cargo#9661](https://github.com/rust-lang/cargo/issues/9661) has discussed it a lot. It's now not a reasonable solution for me.

Oh I understand. I thought you meant to say that upstream's `build.rs` file indicates we can use `$OUT_DIR` instead of `$ASSET_OUT_DIR`. In any case, all of the `sequoia-*` packages are influenced by similar issues, and the way we install these shell files is inconsistent through out all of them. I tested the following to work:

```diff
diff --git i/pkgs/by-name/se/sequoia-wot/package.nix w/pkgs/by-name/se/sequoia-wot/package.nix
index dd12f990049a..4b5c6e27ea8e 100644
--- i/pkgs/by-name/se/sequoia-wot/package.nix
+++ w/pkgs/by-name/se/sequoia-wot/package.nix
@@ -2,6 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitLab,
+  installShellFiles,
   libclang,
   pkg-config,
   nettle,
@@ -30,6 +31,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     pkg-config
     rustPlatform.bindgenHook
+    installShellFiles
   ];
 
   buildInputs = [
@@ -38,10 +40,31 @@ rustPlatform.buildRustPackage rec {
     openssl
     sqlite
   ];
+  # Install shell completion files and manual pages. Unfortunatly it is hard to
+  # predict the paths to all of these files generated during the build, and it
+  # is impossible to control these using `$OUT_DIR` or alike, as implied by
+  # upstream's `build.rs`. This is a general Rust issue also discussed in
+  # https://github.com/rust-lang/cargo/issues/9661, also discussed upstream at:
+  # https://gitlab.com/sequoia-pgp/sequoia-wot/-/issues/56
+  postInstall = ''
+    installShellCompletion --cmd sq-wot \
+      --bash target/*/release/build/sequoia-wot-*/out/sq-wot.bash \
+      --fish target/*/release/build/sequoia-wot-*/out/sq-wot.fish \
+      --zsh  target/*/release/build/sequoia-wot-*/out/_sq-wot
+    # Also elv and powershell are generated there
+    installManPage \
+      target/*/release/build/sequoia-wot-*/out/sq-wot.1 \
+      target/*/release/build/sequoia-wot-*/out/sq-wot-authenticate.1 \
+      target/*/release/build/sequoia-wot-*/out/sq-wot-lookup.1 \
+      target/*/release/build/sequoia-wot-*/out/sq-wot-identify.1 \
+      target/*/release/build/sequoia-wot-*/out/sq-wot-list.1 \
+      target/*/release/build/sequoia-wot-*/out/sq-wot-path.1
+  '';
 
   buildFeatures = [ "sequoia-openpgp/default" ];
 
   nativeCheckInputs = [ gnupg ];
+  doCheck = true;
 
   meta = with lib; {
     description = "A Rust CLI tool for authenticating bindings and exploring a web of trust";
```

Which is based upon what's in `sequoia-sqop`.
