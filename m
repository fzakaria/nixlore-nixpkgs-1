From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gitbutler (0.14.13) (macos)
Date: Mon, 31 Mar 2025 18:35:01 +0000
Message-ID: <394068.c2767080146@nixpkgs.nixlore.dev>
In-Reply-To: <394068@nixpkgs.nixlore.dev>
References: <394068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/394068#issuecomment-2767080146
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see, you're getting this error without the sandbox being enabled.

Could you send in what your `$NIX_SSL_CERT_FILE` is in your normal shell?
Is it `/etc/nix/MyCompanyRootCertificateCombined.pem`?

Does `/etc/nix/MyCompanyRootCertificateCombined.pem` actually exist on your system?

Also what is `$NIX_SSL_CERT_FILE` in your nix build environment?
To find out, try applying this patch to your local checkout of nixpkgs
```patch
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index ce015b099382..8d10475c3487 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -71,6 +71,11 @@ let
       buildPhase = ''
         runHook preBuild

+        echo $NIX_SSL_CERT_FILE
+        cat $NIX_SSL_CERT_FILE
+        echo "Read $NIX_SSL_CERT_FILE successfully"
+        exit 1
+
         if [ -n "''${cargoRoot-}" ]; then
           cd "$cargoRoot"
         fi
diff --git a/pkgs/by-name/md/mdbook/package.nix b/pkgs/by-name/md/mdbook/package.nix
index cd6c6ebe79b9..445cd48d6aed 100644
--- a/pkgs/by-name/md/mdbook/package.nix
+++ b/pkgs/by-name/md/mdbook/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
     allowGitDependencies = false;
-    hash = "sha256-ASPRBAB+elJuyXpPQBm3WI97wD3mjoO1hw0fNHc+KAw=";
+    hash = "";
   };

   nativeBuildInputs = [ installShellFiles ];
```

and try building mdbook with `nix-build -A mdbook`

Can it read it successfully?
Is the path the same as in your config or your shell?
