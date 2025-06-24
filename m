From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] kdePackages.kirigami: backport patch recommended by upstream
Date: Tue, 24 Jun 2025 07:41:18 +0000
Message-ID: <419478.patch.2aa9f0db329a@nixpkgs.nixlore.dev>
In-Reply-To: <419478@nixpkgs.nixlore.dev>
References: <419478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419478/commits/2aa9f0db329a5de14556d9c357f3ae9c7513c90b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kirigami/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/kde/frameworks/kirigami/default.nix b/pkgs/kde/frameworks/kirigami/default.nix
index 83edf8c52654..0c5a3764d71a 100644
--- a/pkgs/kde/frameworks/kirigami/default.nix
+++ b/pkgs/kde/frameworks/kirigami/default.nix
@@ -1,5 +1,6 @@
 {
   stdenv,
+  fetchpatch,
   mkKdeDerivation,
   qtsvg,
   qttools,
@@ -17,6 +18,15 @@ let
   unwrapped = mkKdeDerivation {
     pname = "kirigami";
 
+    # Backport patch recommended by upstream
+    # FIXME: remove in next update
+    patches = [
+      (fetchpatch {
+        url = "https://invent.kde.org/frameworks/kirigami/-/commit/21788be688de90d4f12edb9f45967a481801bd5e.patch";
+        hash = "sha256-BNp1Sc0qSXBJkyKSYW6sq0s2yN959iwnSxaZtOTmaNc=";
+      })
+    ];
+
     extraNativeBuildInputs = [
       qtsvg
       qttools
