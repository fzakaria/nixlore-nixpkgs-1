From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kdePackages.ark: cherry-pick fix for temp directory cleanup
Date: Mon, 15 Jul 2024 18:38:34 +0000
Message-ID: <327449.patch.9a2d00c2e0e8@nixpkgs.nixlore.dev>
In-Reply-To: <327449@nixpkgs.nixlore.dev>
References: <327449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327449/commits/9a2d00c2e0e8866b146d5f9a838b92e33b0741b9
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ark/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index fb9c3d8e596f..897d0c499a36 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -1,11 +1,21 @@
 {
   mkKdeDerivation,
+  fetchpatch,
   libarchive,
   libzip,
 }:
 mkKdeDerivation {
   pname = "ark";
 
+  # Backport fix to clean up temporary folders with Qt 6.7
+  # FIXME: remove in next update
+  patches = [
+    (fetchpatch {
+      url = "https://invent.kde.org/utilities/ark/-/commit/85c5e26f581cf011638a53e62b92e1da8fd55fcd.patch";
+      hash = "sha256-ZjVdKgFoGE0Jme8JhGVn7+PODJqdwHQhglrHzsxePf8=";
+    })
+  ];
+
   extraBuildInputs = [libarchive libzip];
   meta.mainProgram = "ark";
 }
