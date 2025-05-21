From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] zotero: add libGL to library path
Date: Wed, 21 May 2025 16:14:47 +0000
Message-ID: <409474.patch.8f92c79d3730@nixpkgs.nixlore.dev>
In-Reply-To: <409474@nixpkgs.nixlore.dev>
References: <409474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409474/commits/8f92c79d3730bbcf267772c31f3316e0ff87bfd3
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zotero/linux.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index 93a35cc91f55..b2b3ea6c1389 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -140,6 +140,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  dontWrapGApps = true;
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
   postFixup = ''
     for executable in \
       zotero-bin plugin-container updater vaapitest \
@@ -153,5 +158,8 @@ stdenv.mkDerivation (finalAttrs: {
     find . -executable -type f -exec \
       patchelf --set-rpath "$libPath" \
         "$out/usr/lib/zotero-bin-${finalAttrs.version}/{}" \;
+
+    wrapProgram $out/bin/zotero \
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libGL ]}
   '';
 })
