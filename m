From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] libfilezilla: disable-warnings-if-gcc13
Date: Thu, 30 Nov 2023 04:14:22 +0000
Message-ID: <271101.patch.405bd71498f7@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/405bd71498f731f6294e0fe6ba39724a03082328
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 11352816b709..18a518296784 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22766,9 +22766,10 @@ with pkgs;
 
   libfido2 = callPackage ../development/libraries/libfido2 {};
 
-  libfilezilla = darwin.apple_sdk_11_0.callPackage ../development/libraries/libfilezilla {
-    inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices;
-  };
+  libfilezilla = disable-warnings-if-gcc13
+    (darwin.apple_sdk_11_0.callPackage ../development/libraries/libfilezilla {
+      inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices;
+    });
 
   libfishsound = callPackage ../development/libraries/libfishsound { };
 
