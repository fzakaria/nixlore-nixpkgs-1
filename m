From: "Olli Helenius" <liff@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ravedude: add simple version test
Date: Sun, 26 Nov 2023 17:35:49 +0000
Message-ID: <270205.patch.52ef1ef0cc53@nixpkgs.nixlore.dev>
In-Reply-To: <270205@nixpkgs.nixlore.dev>
References: <270205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270205/commits/52ef1ef0cc538f8f77ea6f4649491061071d81c5
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/rust/ravedude/default.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/rust/ravedude/default.nix b/pkgs/development/tools/rust/ravedude/default.nix
index 225b71897c52..e8a406ba8096 100644
--- a/pkgs/development/tools/rust/ravedude/default.nix
+++ b/pkgs/development/tools/rust/ravedude/default.nix
@@ -4,6 +4,8 @@
 , pkg-config
 , udev
 , nix-update-script
+, testers
+, ravedude
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -21,7 +23,13 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [ udev ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = ravedude;
+      version = "v${version}";
+    };
+  };
 
   meta = with lib; {
     description = "Tool to easily flash code onto an AVR microcontroller with avrdude";
