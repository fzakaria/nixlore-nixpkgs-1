From: "areif-dev" <ajreifsnyder@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river-bsp-layout: init at 2.1.0
Date: Fri, 18 Oct 2024 00:24:26 +0000
Message-ID: <349430.patch.a1cba1a4a1fb@nixpkgs.nixlore.dev>
In-Reply-To: <349430@nixpkgs.nixlore.dev>
References: <349430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349430/commits/a1cba1a4a1fb971dba2ac3679cefa0e235da6c69
X-GitHub-Login: areif-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/river-bsp-layout/package.nix | 28 ++++++++++++++++++++
 1 file changed, 28 insertions(+)
 create mode 100644 pkgs/by-name/ri/river-bsp-layout/package.nix

diff --git a/pkgs/by-name/ri/river-bsp-layout/package.nix b/pkgs/by-name/ri/river-bsp-layout/package.nix
new file mode 100644
index 000000000000..a5c64c60fe6a
--- /dev/null
+++ b/pkgs/by-name/ri/river-bsp-layout/package.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "river-bsp-layout";
+  version = "2.1.0";
+
+  src = fetchFromGitHub {
+    owner = "areif-dev";
+    repo = "river-bsp-layout";
+    rev = "v${version}";
+    hash = "sha256-LRVZPAS4V5PtrqyOkKUfrZuwLqPZbLoyjn2DPxCFE2o=";
+  };
+
+  cargoHash = "sha256-CtVyRwfIS8R48LUecKXoak+HHB5yNZ5RgguIWOhyFA8=";
+
+  meta = {
+    homepage = "https://github.com/areif-dev/river-bsp-layout";
+    description = "Binary space partition / grid layout manager for River WM";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ areif-dev ];
+    mainProgram = "river-bsp-layout";
+    platforms = lib.platforms.linux;
+  };
+}
