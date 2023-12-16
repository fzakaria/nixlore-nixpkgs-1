From: "GetPsyched" <priyanshu@getpsyched.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] atlauncher: make binary name static
Date: Sat, 16 Dec 2023 16:24:13 +0000
Message-ID: <274756.patch.eb97e9f92494@nixpkgs.nixlore.dev>
In-Reply-To: <274756@nixpkgs.nixlore.dev>
References: <274756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274756/commits/eb97e9f924943c968545b64e3df77a73fc62b917
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Align this name with meta.mainProgram as that points to the main binary of a
package. Overriding the pname should not break this.
---
 pkgs/by-name/at/atlauncher/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
index f3f0aaa8a33d..c9c4308f4f8e 100644
--- a/pkgs/by-name/at/atlauncher/package.nix
+++ b/pkgs/by-name/at/atlauncher/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/bin $out/share/java
     cp $src $out/share/java/ATLauncher.jar
 
-    makeWrapper ${jre}/bin/java $out/bin/${finalAttrs.pname} \
+    makeWrapper ${jre}/bin/java $out/bin/atlauncher \
       --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ xorg.libXxf86vm udev ]}" \
       --add-flags "-jar $out/share/java/ATLauncher.jar" \
       --add-flags "--working-dir \"\''${XDG_DATA_HOME:-\$HOME/.local/share}/ATLauncher\"" \
