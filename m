From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] konbucase: 4.1.2 -> 4.4.0
Date: Sat, 03 May 2025 00:19:32 +0000
Message-ID: <403787.patch.fe9582f01827@nixpkgs.nixlore.dev>
In-Reply-To: <403787@nixpkgs.nixlore.dev>
References: <403787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403787/commits/fe9582f01827afbd0a71567d482d9ae0a007c711
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ryonakano/konbucase/compare/4.1.2...4.4.0
---
 pkgs/by-name/ko/konbucase/package.nix | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ko/konbucase/package.nix b/pkgs/by-name/ko/konbucase/package.nix
index 905f63f5aa51..6398565d3fde 100644
--- a/pkgs/by-name/ko/konbucase/package.nix
+++ b/pkgs/by-name/ko/konbucase/package.nix
@@ -7,19 +7,22 @@
   vala,
   pkg-config,
   wrapGAppsHook3,
+  blueprint-compiler,
   pantheon,
   gtksourceview5,
+  chcase,
+  libadwaita,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "konbucase";
-  version = "4.1.2";
+  version = "4.4.0";
 
   src = fetchFromGitHub {
     owner = "ryonakano";
     repo = "konbucase";
-    rev = finalAttrs.version;
-    hash = "sha256-md7drxg1JuW6TRJauKOk4Aqjx/V1RVZ+POa5v6DtKwk=";
+    tag = finalAttrs.version;
+    hash = "sha256-56P2RueZSsuQth8IB73r3WYXCQ+rEyfQpGXhLAAeFlY=";
     fetchSubmodules = true;
   };
 
@@ -29,25 +32,28 @@ stdenv.mkDerivation (finalAttrs: {
     vala
     pkg-config
     wrapGAppsHook3
+    blueprint-compiler
   ];
 
   buildInputs = [
     pantheon.granite7
     gtksourceview5
+    chcase
+    libadwaita
   ];
 
   postInstall = ''
     mv $out/bin/com.github.ryonakano.konbucase $out/bin/konbucase
     substituteInPlace $out/share/applications/com.github.ryonakano.konbucase.desktop \
-      --replace 'Exec=com.github.ryonakano.konbucase' 'Exec=${placeholder "out"}/bin/konbucase'
+      --replace-fail "Exec=com.github.ryonakano.konbucase" "Exec=konbucase"
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/ryonakano/konbucase";
     description = "Case converting app suitable for coding or typing";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ galaxy ];
-    platforms = platforms.linux;
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ galaxy ];
+    platforms = lib.platforms.linux;
     mainProgram = "konbucase";
   };
 })
