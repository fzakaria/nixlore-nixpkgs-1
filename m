From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/40] transmission-rss: use new darwin SDK pattern
Date: Fri, 08 Nov 2024 05:11:35 +0000
Message-ID: <354399.patch.daef99a21a98@nixpkgs.nixlore.dev>
In-Reply-To: <354399@nixpkgs.nixlore.dev>
References: <354399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354399/commits/daef99a21a98e51011c68fbaf70dfd29f622c2ff
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/transmission-rss/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/tr/transmission-rss/package.nix b/pkgs/by-name/tr/transmission-rss/package.nix
index e9f89937e51e..f5ebeb4663ee 100644
--- a/pkgs/by-name/tr/transmission-rss/package.nix
+++ b/pkgs/by-name/tr/transmission-rss/package.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, rustPlatform, fetchFromGitHub, pkg-config, curl, openssl, darwin }:
+{ lib, rustPlatform, fetchFromGitHub, pkg-config, curl, openssl }:
 
 rustPlatform.buildRustPackage rec {
   version = "0.3.1";
@@ -8,7 +8,7 @@ rustPlatform.buildRustPackage rec {
     owner = "herlon214";
     repo = pname;
     rev = "5bbad7a81621a194b7a8b11a56051308a7ccbf06";
-    sha256 = "sha256-SkEgxinqPA9feOIF68oewVyRKv3SY6fWWZLGJeH+r4M=";
+    hash = "sha256-SkEgxinqPA9feOIF68oewVyRKv3SY6fWWZLGJeH+r4M=";
   };
 
   cargoPatches = [ ./update-cargo-lock-version.patch ];
@@ -16,11 +16,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-QNMdqoxxY8ao2O44hJxZNgLrPwzu9+ieweTPc7pfFY4=";
 
   nativeBuildInputs = [pkg-config];
-  buildInputs = [curl openssl]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin (with darwin.apple_sdk.frameworks; [
-      Security
-      SystemConfiguration
-    ]);
+  buildInputs = [curl openssl];
 
   OPENSSL_NO_VENDOR = 1;
 
