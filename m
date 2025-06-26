From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] git-sync: refactor `installPhase`
Date: Thu, 26 Jun 2025 16:47:59 +0000
Message-ID: <420280.patch.cdb5e6e881ab@nixpkgs.nixlore.dev>
In-Reply-To: <420280@nixpkgs.nixlore.dev>
References: <420280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420280/commits/cdb5e6e881ab6c3e04d34d2af1f19ae27b32464b
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-sync/package.nix | 52 ++++++++++++++++------------
 1 file changed, 30 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/gi/git-sync/package.nix b/pkgs/by-name/gi/git-sync/package.nix
index 78a17dea1a0c..a8bedbd66bba 100644
--- a/pkgs/by-name/gi/git-sync/package.nix
+++ b/pkgs/by-name/gi/git-sync/package.nix
@@ -27,32 +27,40 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  installPhase = ''
-    mkdir -p $out/bin
-    cp -a git-* $out/bin/
-    cp -a contrib/git-* $out/bin/
-  '';
+  installPhase =
+    let
+      wrapperPath = lib.makeBinPath (
+        [
+          coreutils
+          fswatch
+          git
+          gnugrep
+          gnused
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
+      );
 
-  wrapperPath = lib.makeBinPath (
-    [
-      coreutils
-      fswatch
-      git
-      gnugrep
-      gnused
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ inotify-tools ]
-  );
+    in
+    ''
+      runHook preInstall
 
-  postFixup = ''
-    wrap_path="${wrapperPath}":$out/bin
+      for file in git-*; do
+        install -D -m 755 "$file" -t $out/bin
+      done
 
-    wrapProgram $out/bin/git-sync \
-      --prefix PATH : $wrap_path
+      for file in contrib/git-*; do
+        install -D -m 755 "$file" -t $out/bin
+      done
 
-    wrapProgram $out/bin/git-sync-on-inotify \
-      --prefix PATH : $wrap_path
-  '';
+      wrap_path="${wrapperPath}":$out/bin
+
+      for file in $out/bin/*; do
+        wrapProgram $file \
+          --prefix PATH : $wrap_path
+      done
+
+      runHook postInstall
+    '';
 
   passthru = {
     updateScript = nix-update-script { };
