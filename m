From: "Eric Yen" <eric@ericyen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] Revert "remove collabora from top-level"
Date: Wed, 01 May 2024 02:56:58 +0000
Message-ID: <308151.patch.8846343c2e6c@nixpkgs.nixlore.dev>
In-Reply-To: <308151@nixpkgs.nixlore.dev>
References: <308151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308151/commits/8846343c2e6c929d99a9fb537ac0c876c19784d5
X-GitHub-Login: EricTheMagician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit be094f34b3b0399ea04a40af1367d2275eb8d35e.
---
 pkgs/top-level/all-packages.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4eeaacd39489..4abacdbddff4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33321,6 +33321,15 @@ with pkgs;
     };
     boost = boost179;
   };
+  libreoffice-collabora = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
+    unwrapped = callPackage ../applications/office/libreoffice
+      (libreoffice-args // {
+        variant = "collabora";
+        withHelp = false;
+      });
+  });
+  libreoffice-collabora-unwrapped = libreoffice-collabora.unwrapped;
+
 
   libreoffice-qt = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {
     unwrapped = libsForQt5.callPackage ../applications/office/libreoffice
