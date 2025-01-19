From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.http2-client: fix bounds
Date: Sun, 19 Jan 2025 19:35:53 +0000
Message-ID: <375138.patch.d2712b877f9a@nixpkgs.nixlore.dev>
In-Reply-To: <375138@nixpkgs.nixlore.dev>
References: <375138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375138/commits/d2712b877f9a3f0d482a0b0cf8a1203f85045109
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 32c8b9917678..239f951897ae 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3069,4 +3069,12 @@ self: super: {
     "--extra-include-dirs=${lib.getDev pkgs.opencascade-occt}/include/opencascade"
   ] super.opencascade-hs;
 
+  # https://github.com/haskell-grpc-native/http2-client/pull/96
+  http2-client = appendPatch
+    (fetchpatch {
+      name = "http2-client-fix-build-with-http2-5.2.patch";
+      url = "https://github.com/haskell-grpc-native/http2-client/commit/952a57d1138dc31863a5e387dbda67cbdfcfd9f4.patch";
+      sha256 = "1q0n7338rjz7zl6xpw51lljp7xw1gl128s1d5877kfil3fc23npp";
+    }) super.http2-client;
+
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
