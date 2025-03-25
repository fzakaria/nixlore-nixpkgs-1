From: "imsuck" <imsuck12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mouseless: init at 0.2.0
Date: Tue, 25 Mar 2025 12:40:24 +0000
Message-ID: <393066.patch.961233f91f5e@nixpkgs.nixlore.dev>
In-Reply-To: <393066@nixpkgs.nixlore.dev>
References: <393066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393066/commits/961233f91f5ee39149d44b0896d1d716e17cdcf7
X-GitHub-Login: imsuck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mouseless: update metadata

mouseless: add changelog to metadata
Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>

mouseless: follow convention for description

mouseless: add `platforms = linux` (metadata)
Co-authored-by: awwpotato <153149335+awwpotato@users.noreply.github.com>

mouseless: use `finalAttrs` instead of `let in`
---
 pkgs/by-name/mo/mouseless/package.nix | 34 +++++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/mo/mouseless/package.nix

diff --git a/pkgs/by-name/mo/mouseless/package.nix b/pkgs/by-name/mo/mouseless/package.nix
new file mode 100644
index 000000000000..84e50ab78cc6
--- /dev/null
+++ b/pkgs/by-name/mo/mouseless/package.nix
@@ -0,0 +1,34 @@
+{
+  buildGoModule,
+  fetchFromGitHub,
+  lib,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "mouseless";
+  version = "0.2.0";
+
+  vendorHash = "sha256-2q7L9BVcAaT4h/vUcNjVc5nOAFnb4J3WabcEGxI+hsA=";
+
+  src = fetchFromGitHub {
+    owner = "jbensmann";
+    repo = "mouseless";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-iDSTV2ugvHoBuQWmMg2ILXP/Mlt7eq5B2dVaB0jwJOE=";
+  };
+
+  meta = {
+    description = "Replacement for the mouse in Linux";
+    longDescription = ''
+      This program allows you to control the mouse pointer in Linux
+      with the keyboard. It works in all Linux distributions, even those
+      running with Wayland.
+    '';
+    homepage = "https://github.com/jbensmann/mouseless";
+    changelog = "https://github.com/jbensmann/mouseless/releases/tag/v${finalAttrs.version}";
+    maintainers = with lib.maintainers; [ imsuck ];
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    mainProgram = "mouseless";
+  };
+})
