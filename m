From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lswt: add patch fixing JSON formatting of identifier string
Date: Fri, 04 Apr 2025 11:49:34 +0000
Message-ID: <396008.patch.6e1646769859@nixpkgs.nixlore.dev>
In-Reply-To: <396008@nixpkgs.nixlore.dev>
References: <396008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396008/commits/6e164676985976249f8befa6415646c7b3c4f997
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lswt/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/ls/lswt/package.nix b/pkgs/by-name/ls/lswt/package.nix
index 1bd9c04df8f3..d69a7b509f43 100644
--- a/pkgs/by-name/ls/lswt/package.nix
+++ b/pkgs/by-name/ls/lswt/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromSourcehut,
+  fetchpatch,
   wayland-scanner,
   wayland,
 }:
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-8jP6I2zsDt57STtuq4F9mcsckrjvaCE5lavqKTjhNT0=";
   };
 
+  patches = [
+    # Subject: [PATCH] fix JSON formatting of identifier string
+    (fetchpatch {
+      url = "https://git.sr.ht/~leon_plickat/lswt/commit/d35786da4383388c19f5437128fd393a6f16f74f.patch";
+      hash = "sha256-3RTq8BXRR7MgKV0BueoOjPORMrYVAKNbKR74hZ75W/Y=";
+    })
+  ];
+
   nativeBuildInputs = [ wayland-scanner ];
   buildInputs = [ wayland ];
 
