From: "Fabian Otto" <fabian.otto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use NIX_SSL_CERT_FILE if set for vendoring cargo dependencies
Date: Fri, 31 Jan 2025 21:51:22 +0000
Message-ID: <378358.patch.1fd9e6140013@nixpkgs.nixlore.dev>
In-Reply-To: <378358@nixpkgs.nixlore.dev>
References: <378358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378358/commits/1fd9e6140013de18c7e38f130c7fce628a85608d
X-GitHub-Login: zickzackv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this should fix issue #304483. when running fetchCargoTarball behind a
cooperate MITM ssl proxy
---
 pkgs/build-support/rust/fetch-cargo-tarball/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
index 0821592e1fe1..a7149db1c76c 100644
--- a/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
+++ b/pkgs/build-support/rust/fetch-cargo-tarball/default.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (
       ${cargoUpdateHook}
 
       # Override the `http.cainfo` option usually specified in `.cargo/config`.
-      export CARGO_HTTP_CAINFO=${cacert}/etc/ssl/certs/ca-bundle.crt
+      export CARGO_HTTP_CAINFO="''${NIX_SSL_CERT_FILE:-${cacert}/etc/ssl/certs/ca-bundle.crt}
 
       if grep '^source = "git' Cargo.lock; then
           echo
