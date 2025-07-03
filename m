From: "Joshua Park" <git@joshprk.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jsonkdl: init at 1.0.0
Date: Thu, 03 Jul 2025 07:14:08 +0000
Message-ID: <421988.patch.1f73ec293411@nixpkgs.nixlore.dev>
In-Reply-To: <421988@nixpkgs.nixlore.dev>
References: <421988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421988/commits/1f73ec293411ef263d289fe887d3dee3aa290c00
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsonkdl/package.nix | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)
 create mode 100644 pkgs/by-name/js/jsonkdl/package.nix

diff --git a/pkgs/by-name/js/jsonkdl/package.nix b/pkgs/by-name/js/jsonkdl/package.nix
new file mode 100644
index 000000000000..a6ce90879962
--- /dev/null
+++ b/pkgs/by-name/js/jsonkdl/package.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  rustPlatform,
+  fetchCrate,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "jsonkdl";
+  version = "1.0.0";
+
+  src = fetchCrate {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-4k6gwThkS9OfdM412Mi/Scv+4wIKIXuCA5lVuJ7IRiY=";
+  };
+
+  cargoHash = "sha256-9dHS41ZyI9vna0w8N6/PXsmObKPHUi25JPFLsEaxG/A=";
+
+  meta = {
+    description = "JSON to KDL converter";
+    homepage = "https://github.com/joshprk/jsonkdl";
+    changelog = "https://github.com/joshprk/jsonkdl/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      joshprk
+      kiara
+    ];
+    mainProgram = "jsonkdl";
+  };
+})
