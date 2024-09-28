From: "QuincePie" <flaky@quincepie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-cargo-tarball: use NIX_SSL_CERT_FILE when available
Date: Sat, 28 Sep 2024 16:19:01 +0000
Message-ID: <345130.patch.2947e61e6bb5@nixpkgs.nixlore.dev>
In-Reply-To: <345130@nixpkgs.nixlore.dev>
References: <345130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345130/commits/2947e61e6bb5de1b8ea68f65d7448bdd3ab3be61
X-GitHub-Login: Quince-Pie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/fetch-cargo-tarball/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index c16f3540e6ae..790a46365eed 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -114,7 +114,11 @@ stdenv.mkDerivation (
       ${cargoUpdateHook}
 
       # Override the `http.cainfo` option usually specified in `.cargo/config`.
-      export CARGO_HTTP_CAINFO=${cacert}/etc/ssl/certs/ca-bundle.crt
+      if [[ -n $NIX_SSL_CERT_FILE ]]; then
+        export CARGO_HTTP_CAINFO=$NIX_SSL_CERT_FILE
+      else
+        export CARGO_HTTP_CAINFO=${cacert}/etc/ssl/certs/ca-bundle.crt
+      fi
 
       if grep '^source = "git' Cargo.lock; then
           echo
