From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] cyme: add passthru.tests.version
Date: Mon, 27 Nov 2023 02:55:01 +0000
Message-ID: <270331.patch.cc390604e685@nixpkgs.nixlore.dev>
In-Reply-To: <270331@nixpkgs.nixlore.dev>
References: <270331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270331/commits/cc390604e6853561a6af0588e2fcbf68f03509a7
X-GitHub-Login: rhysmdnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyme/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cy/cyme/package.nix b/pkgs/by-name/cy/cyme/package.nix
index 89e02809a612..7f14863a2ecd 100644
--- a/pkgs/by-name/cy/cyme/package.nix
+++ b/pkgs/by-name/cy/cyme/package.nix
@@ -8,6 +8,8 @@
 , libusb1
 , udev
 , nix-update-script
+, testers
+, cyme
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -46,7 +48,12 @@ rustPlatform.buildRustPackage rec {
     "--skip=test_run"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.version = testers.testVersion {
+      package = cyme;
+    };
+  };
 
   meta = with lib; {
     homepage = "https://github.com/tuna-f1sh/cyme";
