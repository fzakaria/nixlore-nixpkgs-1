From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/22] denort: init at 2.2.12
Date: Thu, 15 May 2025 19:12:08 +0000
Message-ID: <407434.patch.87ee74cef46a@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/87ee74cef46aecf0ec09b0aa5d8f04df97f2728c
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/denort/package.nix | 30 ++++++++++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/de/denort/package.nix

diff --git a/pkgs/by-name/de/denort/package.nix b/pkgs/by-name/de/denort/package.nix
new file mode 100644
index 000000000000..3df1f602e882
--- /dev/null
+++ b/pkgs/by-name/de/denort/package.nix
@@ -0,0 +1,30 @@
+{
+  deno,
+  lib,
+}:
+deno.overrideAttrs (
+  final: prev: {
+    pname = "denort";
+    buildAndTestSubdir = "cli/rt";
+    postInstall = "";
+    installCheckPhase = "";
+    passthru = { };
+    meta = with lib; {
+      homepage = "https://deno.land/";
+      changelog = "https://github.com/denoland/deno/releases/tag/v${final.version}";
+      description = "Slim version of the deno runtime, used bundled with deno projects into standalone binaries";
+      license = licenses.mit;
+      mainProgram = "denort";
+      maintainers = with maintainers; [
+        jk
+        ofalvai
+      ];
+      platforms = [
+        "x86_64-linux"
+        "aarch64-linux"
+        "x86_64-darwin"
+        "aarch64-darwin"
+      ];
+    };
+  }
+)
