From: "Tawsif Hossain Shafi" <thshafi170@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] update `makeWrapperArgs` and add `bash` to `nativeBuildInputs`
Date: Thu, 29 May 2025 09:35:20 +0000
Message-ID: <412027.patch.2a448136ca66@nixpkgs.nixlore.dev>
In-Reply-To: <412027@nixpkgs.nixlore.dev>
References: <412027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412027/commits/2a448136ca662b941c77151aa670723f8124eeca
X-GitHub-Login: Tenshou170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/waydroid-helper/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/waydroid-helper/package.nix b/pkgs/by-name/wa/waydroid-helper/package.nix
index 27e870d93aba..df54ec00ae58 100644
--- a/pkgs/by-name/wa/waydroid-helper/package.nix
+++ b/pkgs/by-name/wa/waydroid-helper/package.nix
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication rec {
     pkg-config
     wrapGAppsHook4
     desktop-file-utils
+    bash
     fakeroot
     gobject-introspection
   ];
@@ -81,7 +82,10 @@ python3Packages.buildPythonApplication rec {
 
   dontWrapGApps = true;
 
-  makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+    "--prefix PATH : ${lib.makeBinPath [ fakeroot ]}"
+  ];
 
   postInstallCheck = ''
     mesonCheckPhase
