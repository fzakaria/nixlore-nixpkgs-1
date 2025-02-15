From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] man-pages: provide simple install check
Date: Sat, 15 Feb 2025 18:47:24 +0000
Message-ID: <382390.patch.0bf298395140@nixpkgs.nixlore.dev>
In-Reply-To: <382390@nixpkgs.nixlore.dev>
References: <382390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382390/commits/0bf298395140d9696ba7d46d8871f16020c8a656
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/man-pages/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/ma/man-pages/package.nix b/pkgs/by-name/ma/man-pages/package.nix
index 294db9387354..f95b65867e4d 100644
--- a/pkgs/by-name/ma/man-pages/package.nix
+++ b/pkgs/by-name/ma/man-pages/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   directoryListingUpdater,
+  man,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -14,8 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-3aou2i6NKG++wiHRFfEtP/9dNsxQZs3+zI0koljVixk=";
   };
 
+  nativeInstallCheckInputs = [ man ];
+
   dontBuild = true;
   enableParallelInstalling = true;
+  doInstallCheck = true;
 
   makeFlags = [
     "-R"
@@ -33,6 +37,17 @@ stdenv.mkDerivation (finalAttrs: {
     export DISTDATE="$(date --utc --date="@$SOURCE_DATE_EPOCH")"
   '';
 
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Check for a few well‐known man pages
+    for page in ldd write printf null hosts random ld.so; do
+      man -M "$out/share/man" -P cat "$page" >/dev/null
+    done
+
+    runHook postInstallCheck
+  '';
+
   passthru.updateScript = directoryListingUpdater {
     url = "https://www.kernel.org/pub/linux/docs/man-pages/";
   };
