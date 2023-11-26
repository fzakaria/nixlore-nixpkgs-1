From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ravedude: add updateScript
Date: Sun, 26 Nov 2023 17:35:47 +0000
Message-ID: <270205.patch.acc2979ea32b@nixpkgs.nixlore.dev>
In-Reply-To: <270205@nixpkgs.nixlore.dev>
References: <270205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270205/commits/acc2979ea32b43b96ec45f49ec67a01e57110476
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/ravedude/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
index ea5812e5ad1e..1292c6c71f22 100644
--- a/pkgs/development/tools/rust/ravedude/default.nix
+++ b/pkgs/development/tools/rust/ravedude/default.nix
@@ -3,6 +3,7 @@
 , fetchCrate
 , pkg-config
 , udev
+, nix-update-script
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,6 +21,8 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ udev ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "Tool to easily flash code onto an AVR microcontroller with avrdude";
     homepage = "https://crates.io/crates/ravedude";
