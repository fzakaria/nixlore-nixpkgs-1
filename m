From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] podman-desktop: skip to install playwright
Date: Tue, 03 Dec 2024 14:01:04 +0000
Message-ID: <361460.patch.1eaf324be190@nixpkgs.nixlore.dev>
In-Reply-To: <361460@nixpkgs.nixlore.dev>
References: <361460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361460/commits/1eaf324be19044d664e94ee192fed23fab13fa37
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/virtualization/podman-desktop/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
index 56c02d02486d..4911148f8bb8 100644
--- a/pkgs/applications/virtualization/podman-desktop/default.nix
+++ b/pkgs/applications/virtualization/podman-desktop/default.nix
@@ -43,9 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'process.resourcesPath' "'$out/share/lib/podman-desktop/resources'"
     substituteInPlace "extensions/podman/packages/extension/src/util.ts" \
       --replace-fail '(process as any).resourcesPath' "'$out/share/lib/podman-desktop/resources'"
+    substituteInPlace 'package.json' \
+      --replace-fail 'playwright install' 'true'
   '';
 
-  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+  env = {
+    ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+    PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+  };
 
   nativeBuildInputs = [
     makeWrapper nodejs pnpm_9.configHook
