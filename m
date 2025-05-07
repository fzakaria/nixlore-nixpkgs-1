From: "salledelavage" <salledelavager@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gysmo: init at 0.2.1
Date: Wed, 07 May 2025 12:18:49 +0000
Message-ID: <404903.patch.040fc645af37@nixpkgs.nixlore.dev>
In-Reply-To: <404903@nixpkgs.nixlore.dev>
References: <404903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404903/commits/040fc645af376fef7a010ddffad6fac0a94ad4b7
X-GitHub-Login: grosheth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gy/gysmo/package.nix | 37 +++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/gy/gysmo/package.nix

diff --git a/pkgs/by-name/gy/gysmo/package.nix b/pkgs/by-name/gy/gysmo/package.nix
new file mode 100644
index 000000000000..65172a9d2e6b
--- /dev/null
+++ b/pkgs/by-name/gy/gysmo/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "gysmo";
+  version = "0.2.1";
+
+  src = fetchFromGitHub {
+    owner = "grosheth";
+    repo = "gysmo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-zJ0+OwE17h+BJpzRnykDCSjB2sHz4qcpcq5YcNdKzVU=";
+  };
+
+  vendorHash = null;
+
+  meta = {
+    description = "Display system information with a focus on customization and aesthetics";
+    longDescription = ''
+      Gysmo is a terminal application that lets you display system information in a visually appealing way.
+      Although, it is not limited to just system information, as it can also display any text you want.
+      It is designed to be highly customizable, allowing users to tailor the output to their preferences.
+
+      The following link contains all the documentation you need to get started:
+      https://github.com/grosheth/gysmo/blob/main/README.md
+    '';
+    homepage = "https://github.com/grosheth/gysmo";
+    changelog = "https://github.com/grosheth/gysmo/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grosheth ];
+    mainProgram = "gysmo";
+    platforms = lib.platforms.linux;
+  };
+})
