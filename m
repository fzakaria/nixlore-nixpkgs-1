From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swt: modernize and fix license
Date: Fri, 11 Dec 2026 22:01:45 +0000
Message-ID: <601050.patch.f93dbcec951a@nixpkgs.nixlore.dev>
In-Reply-To: <601050@nixpkgs.nixlore.dev>
References: <601050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601050/commits/f93dbcec951a3586373ee224e4c11c92b1a858f1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SWT is licensed under the EPL-2.0 which wasn't listed.
The package also includes code from WebKit JavaScriptCore (BSD2) and
PngDeflater (MIT).

(cherry picked from commit f8a6a218df97e190e2ae87a135f4bf868fff6ee0)
---
 pkgs/by-name/sw/swt/package.nix | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index 04c228b2f46f..4a613cec5a3b 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -140,13 +140,18 @@ stdenv.mkDerivation (finalAttrs: {
       A widget toolkit for Java to access the user-interface facilities of
       the operating systems on which it is implemented.
     '';
-    license = with lib.licenses; [
-      # All of these are located in the about_files directory of the source
-      ijg
-      lgpl21
-      mpl11
-      mpl20
-    ];
+    license =
+      with lib.licenses;
+      AND [
+        epl20
+        # These are located in the about_files directory of the source
+        ijg
+        lgpl21Only
+        mpl11
+        mpl20
+        bsd2
+        mit
+      ];
     maintainers = with lib.maintainers; [ mio ];
     # The darwin src zip file holds simply a prebuilt swt.jar file
     sourceProvenance = lib.optionals stdenv.hostPlatform.isDarwin [
