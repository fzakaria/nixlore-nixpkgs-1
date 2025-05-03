From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] chcase: init at 2.3.0
Date: Sat, 03 May 2025 00:19:33 +0000
Message-ID: <403787.patch.f881b6ad2326@nixpkgs.nixlore.dev>
In-Reply-To: <403787@nixpkgs.nixlore.dev>
References: <403787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403787/commits/f881b6ad23266ae7b68fc7776274ae894c9a2af5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chcase/package.nix | 38 ++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/ch/chcase/package.nix

diff --git a/pkgs/by-name/ch/chcase/package.nix b/pkgs/by-name/ch/chcase/package.nix
new file mode 100644
index 000000000000..6530a2b82035
--- /dev/null
+++ b/pkgs/by-name/ch/chcase/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  vala,
+  pkg-config,
+  blueprint-compiler,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "chcase";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "ryonakano";
+    repo = "chcase";
+    tag = finalAttrs.version;
+    hash = "sha256-3TuAnuWV3Sm1T76Go4NWe2eA55ImR1TFYoCUnqfp9DE=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    vala
+    pkg-config
+    blueprint-compiler
+  ];
+
+  meta = {
+    homepage = "https://github.com/ryonakano/chcase";
+    description = "Small library to convert case of a given string";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ emaryn ];
+  };
+})
