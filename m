From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 067/100] libfilezilla: pin back to gcc12Stdenv
Date: Thu, 30 Nov 2023 04:14:46 +0000
Message-ID: <271101.patch.70ca7cadf7ee@nixpkgs.nixlore.dev>
In-Reply-To: <271101@nixpkgs.nixlore.dev>
References: <271101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271101/commits/70ca7cadf7ee4b676ad3054ae185b02616678f05
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9cc784c967a2..cd9aca518776 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22778,10 +22778,11 @@ with pkgs;
 
   libfido2 = callPackage ../development/libraries/libfido2 {};
 
-  libfilezilla = disable-warnings-if-gcc13
-    (darwin.apple_sdk_11_0.callPackage ../development/libraries/libfilezilla {
+  libfilezilla =
+    darwin.apple_sdk_11_0.callPackage ../development/libraries/libfilezilla {
       inherit (darwin.apple_sdk_11_0.frameworks) ApplicationServices;
-    });
+      stdenv = gcc12Stdenv;
+    };
 
   libfishsound = callPackage ../development/libraries/libfishsound { };
 
