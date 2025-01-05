From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] haskellPackages.http2-client: fix w/ current http2, tls, network
Date: Sun, 05 Jan 2025 01:30:34 +0000
Message-ID: <371032.patch.454424ea0f34@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032/commits/454424ea0f3433afda421de26ae97754ee7d35b2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 9d1b9e93a7f5..c766648836bd 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2734,13 +2734,17 @@ self: super: {
     "--extra-include-dirs=${lib.getDev pkgs.opencascade-occt}/include/opencascade"
   ] super.opencascade-hs;
 
+  # https://github.com/haskell-grpc-native/http2-client/pull/95
   # https://github.com/haskell-grpc-native/http2-client/pull/96
-  http2-client = appendPatch
+  # https://github.com/haskell-grpc-native/http2-client/pull/97
+  # Apply patch for http2 >= 5.2, allow tls >= 2.1 and network >= 3.2
+  http2-client = appendPatches [
     (fetchpatch {
-      name = "http2-client-fix-build-with-http2-5.2.patch";
-      url = "https://github.com/haskell-grpc-native/http2-client/commit/952a57d1138dc31863a5e387dbda67cbdfcfd9f4.patch";
-      sha256 = "1q0n7338rjz7zl6xpw51lljp7xw1gl128s1d5877kfil3fc23npp";
-    }) super.http2-client;
+      name = "http2-client-fix-build-with-http2-5.3.patch";
+      url = "https://github.com/haskell-grpc-native/http2-client/pull/97/commits/95143e4843253913097838ab791ef39ddfd90b33.patch";
+      sha256 = "09205ziac59axld8v1cyxa9xl42srypaq8d1gf6y3qwpmrx3rgr9";
+    })
+  ] (doJailbreak super.http2-client);
 
   # 2025-01-23: jailbreak to allow base >= 4.17
   warp-systemd = doJailbreak super.warp-systemd;
