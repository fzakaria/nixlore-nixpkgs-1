From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash-rs: 0.7.4 -> 0.7.5
Date: Sun, 02 Mar 2025 01:07:44 +0000
Message-ID: <382251.c2692499223@nixpkgs.nixlore.dev>
In-Reply-To: <382251@nixpkgs.nixlore.dev>
References: <382251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382251#issuecomment-2692499223
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a temporary fix you could add to your local checkout of nixpkgs:
```patch
diff --git a/pkgs/build-support/rust/fetch-cargo-vendor.nix b/pkgs/build-support/rust/fetch-cargo-vendor.nix
index ce015b099382..5cb2de7c7619 100644
--- a/pkgs/build-support/rust/fetch-cargo-vendor.nix
+++ b/pkgs/build-support/rust/fetch-cargo-vendor.nix
@@ -61,7 +61,6 @@ let
       nativeBuildInputs =
         [
           fetchCargoVendorUtil
-          cacert
         ]
         ++ lib.optionals allowGitDependencies [
           nix-prefetch-git
@@ -75,6 +74,8 @@ let
           cd "$cargoRoot"
         fi

+        export NIX_SSL_CERT_FILE="${cacert}/etc/ssl/certs/ca-bundle.crt";
+
         fetch-cargo-vendor-util create-vendor-staging ./Cargo.lock "$out"

         runHook postBuild
```
