From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] typesense: refactor
Date: Mon, 07 Jul 2025 03:02:10 +0000
Message-ID: <423085.patch.30bac5537b9a@nixpkgs.nixlore.dev>
In-Reply-To: <423085@nixpkgs.nixlore.dev>
References: <423085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423085/commits/30bac5537b9aabe2b436b081cb9eae3bd0149b3c
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typesense/package.nix | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ty/typesense/package.nix b/pkgs/by-name/ty/typesense/package.nix
index 82521eef6ed9..efb51a480482 100644
--- a/pkgs/by-name/ty/typesense/package.nix
+++ b/pkgs/by-name/ty/typesense/package.nix
@@ -30,8 +30,11 @@ stdenv.mkDerivation {
   sourceRoot = ".";
 
   installPhase = ''
-    mkdir -p $out/bin
-    cp $sourceRoot/typesense-server $out/bin
+    runHook preInstall
+
+    install -Dm0755 typesense-server $out/bin/typesense-server
+
+    runHook postInstall
   '';
 
   passthru = {
@@ -39,11 +42,11 @@ stdenv.mkDerivation {
     updateScript = ./update.sh;
   };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://typesense.org";
-    description = "Typesense is a fast, typo-tolerant search engine for building delightful search experiences";
+    description = "Fast, typo-tolerant search engine for building delightful search experiences";
     mainProgram = "typesense-server";
-    license = licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     # There has been an attempt at building this from source, which were deemed
     # unfeasible at the time of writing this (July 2023) for the following reasons.
     # - Pre 0.25 would have been possible, but typesense has switched to bazel for 0.25+,
@@ -59,13 +62,13 @@ stdenv.mkDerivation {
     #     try to download stuff via cmake again, which is not possible in the sandbox.
     #     This is where I stopped trying for now.
     # XXX: retry once typesense has officially released their bazel based build.
-    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "aarch64-linux"
-      "aarch64-darwin"
       "x86_64-linux"
+      "aarch64-darwin"
       "x86_64-darwin"
     ];
-    maintainers = with maintainers; [ oddlama ];
+    maintainers = with lib.maintainers; [ oddlama ];
   };
 }
