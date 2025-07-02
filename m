From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] json2kdl: init at 0.2.0
Date: Wed, 02 Jul 2025 07:00:21 +0000
Message-ID: <421700.patch.e4c8262dd4e5@nixpkgs.nixlore.dev>
In-Reply-To: <421700@nixpkgs.nixlore.dev>
References: <421700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421700/commits/e4c8262dd4e566c0d6dd220aa85b7bac882a7867
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/json2kdl/package.nix | 31 ++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/by-name/js/json2kdl/package.nix

diff --git a/pkgs/by-name/js/json2kdl/package.nix b/pkgs/by-name/js/json2kdl/package.nix
new file mode 100644
index 000000000000..8dd35df0f5de
--- /dev/null
+++ b/pkgs/by-name/js/json2kdl/package.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "json2kdl";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "AgathaSorceress";
+    repo = "json2kdl";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NVpIHbv7vbppe+g7YK9OY2oL7axmqG8Kmuv4kO8Jyjs=";
+  };
+
+  cargoHash = "sha256-PK/DduEy0BfHt0asEUR41lvUl++w/UTqZ0HFSuO2OVI=";
+
+  meta = {
+    description = "Program that converts JSON files to KDL";
+    homepage = "https://github.com/AgathaSorceress/json2kdl";
+    license = lib.licenses.nvpl7Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      feathecutie
+      kiara
+    ];
+    mainProgram = "json2kdl";
+  };
+})
