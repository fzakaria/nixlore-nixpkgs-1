From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixVersions.nix_2_19: init at 2.19.1
Date: Sat, 06 Jan 2024 15:48:36 +0000
Message-ID: <279184.patch.91adcf58021f@nixpkgs.nixlore.dev>
In-Reply-To: <279184@nixpkgs.nixlore.dev>
References: <279184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279184/commits/91adcf58021fefec1733ecd9b5ba8b04960fe25b
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3773ebf41aecaa303cd21da71a121530ac146528)
---
 pkgs/tools/package-management/nix/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index aeb2a182336e..d222de13cbc8 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -4,7 +4,6 @@
 , boehmgc
 , callPackage
 , fetchFromGitHub
-, fetchurl
 , fetchpatch
 , fetchpatch2
 , runCommand
@@ -238,6 +237,14 @@ in lib.makeExtensible (self: ({
     ];
   };
 
+  nix_2_19 = common {
+    version = "2.19.1";
+    hash = "sha256-OzAeQwlAF4l0h2uBWGIPvGBYNL6MpBfrdRKwHTRQXl4=";
+    patches = [
+      patch-rapidcheck-shared
+    ];
+  };
+
   # The minimum Nix version supported by Nixpkgs
   # Note that some functionality *might* have been backported into this Nix version,
   # making this package an inaccurate representation of what features are available
