From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] podman-desktop: use --replace-fail instead of --replace
Date: Sun, 22 Sep 2024 04:44:59 +0000
Message-ID: <343648.patch.c1afccdb826f@nixpkgs.nixlore.dev>
In-Reply-To: <343648@nixpkgs.nixlore.dev>
References: <343648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343648/commits/c1afccdb826f4f2ddcf05ffafd43cda1a4dc153b
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/virtualization/podman-desktop/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index b9802ad2d4d3..834199011490 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -36,11 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   postPatch = ''
-    for file in packages/main/src/tray-animate-icon.ts extensions/podman/packages/extension/src/util.ts packages/main/src/plugin/certificates.ts; do
+    for file in packages/main/src/tray-animate-icon.ts packages/main/src/plugin/certificates.ts; do
       substituteInPlace "$file" \
-        --replace 'process.resourcesPath'          "'$out/share/lib/podman-desktop/resources'" \
-        --replace '(process as any).resourcesPath' "'$out/share/lib/podman-desktop/resources'"
+        --replace-fail 'process.resourcesPath' "'$out/share/lib/podman-desktop/resources'"
     done
+    substituteInPlace "extensions/podman/packages/extension/src/util.ts" \
+      --replace-fail '(process as any).resourcesPath' "'$out/share/lib/podman-desktop/resources'"
   '';
 
   ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
