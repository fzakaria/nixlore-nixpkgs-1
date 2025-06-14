From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mailutils: explicitly use gsasl
Date: Sat, 14 Jun 2025 11:53:06 +0000
Message-ID: <416667.patch.80f9aacd2e9f@nixpkgs.nixlore.dev>
In-Reply-To: <416667@nixpkgs.nixlore.dev>
References: <416667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416667/commits/80f9aacd2e9fbfd3ecba28c5841f4dc60cef6d1e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is also explicitly referenced in the relevant configure flag
and this means we can move mailutils to pkgs/by-name.
---
 pkgs/tools/networking/mailutils/default.nix | 4 ++--
 pkgs/top-level/all-packages.nix             | 4 +---
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/networking/mailutils/default.nix b/pkgs/tools/networking/mailutils/default.nix
index 32afa9d9bbcd..41ba0f19a981 100644
--- a/pkgs/tools/networking/mailutils/default.nix
+++ b/pkgs/tools/networking/mailutils/default.nix
@@ -21,7 +21,7 @@
   readline,
   ncurses,
   python3,
-  sasl,
+  gsasl,
   system-sendmail,
   libxcrypt,
   mkpasswd,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       ncurses
       pam
       readline
-      sasl
+      gsasl
       libxcrypt
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ nettools ]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7e155283026..dca4fdcf1f12 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3749,9 +3749,7 @@ with pkgs;
     libtool = if stdenv.hostPlatform.isDarwin then cctools else libtool;
   };
 
-  mailutils = callPackage ../tools/networking/mailutils {
-    sasl = gsasl;
-  };
+  mailutils = callPackage ../tools/networking/mailutils { };
 
   man = man-db;
 
