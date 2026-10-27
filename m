From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/42] notepad-next: install AppStream metainfo
Date: Tue, 27 Oct 2026 09:19:49 +0000
Message-ID: <579597.patch.50f95702ef03@nixpkgs.nixlore.dev>
In-Reply-To: <579597@nixpkgs.nixlore.dev>
References: <579597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579597/commits/50f95702ef03f383a4c2fcd1c7af5cb3fccba41f
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027091949.QUE8Tov5c3VIHQa8AEyihdMo8VmilvuYME8Nc2OHRSA@z>

Assisted-by: Claude:claude-opus-5-5
---
 pkgs/by-name/no/notepad-next/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/no/notepad-next/package.nix b/pkgs/by-name/no/notepad-next/package.nix
index 5f3e87cf804d..a7656daf2e60 100644
--- a/pkgs/by-name/no/notepad-next/package.nix
+++ b/pkgs/by-name/no/notepad-next/package.nix
@@ -102,13 +102,17 @@ stdenv.mkDerivation (finalAttrs: {
     echo "target_link_libraries(lexilla PRIVATE scintilla)" >> thirdparty/CMakeLists.txt
   '';
 
-  postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/NotepadNext.app $out/Applications/
-    rm -rf $out/share
-    mkdir -p $out/bin
-    ln -s $out/Applications/NotepadNext.app/Contents/MacOS/NotepadNext $out/bin/NotepadNext
-  '';
+  postInstall =
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      install -Dm644 ../deploy/linux/com.github.dail8859.NotepadNext.metainfo.xml -t $out/share/metainfo
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/Applications
+      mv $out/NotepadNext.app $out/Applications/
+      rm -rf $out/share
+      mkdir -p $out/bin
+      ln -s $out/Applications/NotepadNext.app/Contents/MacOS/NotepadNext $out/bin/NotepadNext
+    '';
 
   meta = with lib; {
     homepage = "https://github.com/dail8859/NotepadNext";
