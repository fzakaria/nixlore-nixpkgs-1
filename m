From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] playwright-driver: expose chromium executablePath
Date: Fri, 11 Dec 2026 16:37:17 +0000
Message-ID: <600899.patch.15ef14d7c65a@nixpkgs.nixlore.dev>
In-Reply-To: <600899@nixpkgs.nixlore.dev>
References: <600899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600899/commits/15ef14d7c65afa512a1020a03c552abbd31f1f35
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/playwright/chromium.nix | 29 +++++++++++---------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index d201c38612ec..79acbe40cee9 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -47,17 +47,17 @@ let
       inherit revision browserVersion;
     }).${system} or throwSystem;
 
-  # Playwright expects different directory names for different architectures:
-  # - linux-x64 expects: chrome-linux64
-  # - linux-arm64 expects: chrome-linux-arm64
-  chromeDir =
-    {
-      x86_64-linux = "chrome-linux64";
-      aarch64-linux = "chrome-linux-arm64";
-    }
-    .${system} or throwSystem;
+  # Path of the browser executable relative to the component root.
+  # Playwright expects the browser at these paths.
+  executables = {
+    x86_64-linux = "chrome-linux64/chrome";
+    aarch64-linux = "chrome-linux-arm64/chrome";
+    aarch64-darwin = "chrome-mac-arm64/Google Chrome for Testing.app/Contents/MacOS/Google Chrome for Testing";
+  };
+  executable = executables.${system} or throwSystem;
+  chromeDir = dirOf executable;
 
-  chromium-linux = stdenv.mkDerivation {
+  chromium-linux = stdenv.mkDerivation (finalAttrs: {
     name = "playwright-chromium";
     src = fetchzip {
       inherit (download) url stripRoot;
@@ -125,15 +125,18 @@ let
       rm "$out/${chromeDir}/libvulkan.so.1"
       ln -s -t "$out/${chromeDir}" "${lib.getLib vulkan-loader}/lib/libvulkan.so.1"
     '';
-  };
-  chromium-darwin = fetchzip {
+
+    passthru.executablePath = "${finalAttrs.finalPackage}/${executable}";
+  });
+  chromium-darwin = fetchzip (finalAttrs: {
     inherit (download) url stripRoot;
+    passthru.executablePath = "${finalAttrs.finalPackage}/${executable}";
     hash =
       {
         aarch64-darwin = "sha256-utaf65JcLlAXmXCxChPWi5YxbYQA77IYvgFNgW1ALtQ=";
       }
       .${system} or throwSystem;
-  };
+  });
 in
 {
   x86_64-linux = chromium-linux;
