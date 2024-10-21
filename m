From: "aktaboot" <akhtaboot@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] syncstorage-rs: add passthru.updateScript
Date: Mon, 21 Oct 2024 07:59:12 +0000
Message-ID: <350176.patch.d2c9de5e7c2f@nixpkgs.nixlore.dev>
In-Reply-To: <350176@nixpkgs.nixlore.dev>
References: <350176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350176/commits/d2c9de5e7c2f48328a5817a1cb8e6dab4adfbf94
X-GitHub-Login: aktaboot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/syncstorage-rs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sy/syncstorage-rs/package.nix b/pkgs/by-name/sy/syncstorage-rs/package.nix
index be1765ce034a..51dc44b14e34 100644
--- a/pkgs/by-name/sy/syncstorage-rs/package.nix
+++ b/pkgs/by-name/sy/syncstorage-rs/package.nix
@@ -6,6 +6,7 @@
 , libmysqlclient
 , makeBinaryWrapper
 , lib
+, nix-update-script
 }:
 
 let
@@ -56,6 +57,8 @@ rustPlatform.buildRustPackage rec {
   # almost all tests need a DB to test against
   doCheck = false;
 
+  passthru.updateScript = nix-update-script {};
+
   meta = {
     description = "Mozilla Sync Storage built with Rust";
     homepage = "https://github.com/mozilla-services/syncstorage-rs";
