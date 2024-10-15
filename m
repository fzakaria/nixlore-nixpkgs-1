From: "Josh Rickmar" <jrick@zettaport.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libressl: 3.9.2 -> 4.0.0
Date: Tue, 15 Oct 2024 20:29:47 +0000
Message-ID: <348877.patch.c424307a7e0f@nixpkgs.nixlore.dev>
In-Reply-To: <348877@nixpkgs.nixlore.dev>
References: <348877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348877/commits/c424307a7e0f2c4730633458f33837fe38689320
X-GitHub-Login: jrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libressl/default.nix | 5 +++++
 pkgs/top-level/all-packages.nix                 | 5 +++--
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index f6cf4a6e62c8..0924285cae87 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -151,4 +151,9 @@ in {
       })
     ];
   };
+
+  libressl_4_0 = generic {
+    version = "4.0.0";
+    hash = "sha256-TYQZVfCsw9/HHQ49018oOvRhIiNQ4mhD/qlzHAJGoeQ=";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d60050bd692d..85ad60a3400a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22396,9 +22396,10 @@ with pkgs;
     libressl_3_6
     libressl_3_7
     libressl_3_8
-    libressl_3_9;
+    libressl_3_9
+    libressl_4_0;
 
-  libressl = libressl_3_9;
+  libressl = libressl_4_0;
 
   boringssl = callPackage ../development/libraries/boringssl { };
 
