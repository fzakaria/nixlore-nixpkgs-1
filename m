From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] godotpcktool: init at 2.1
Date: Tue, 14 Jan 2025 20:10:09 +0000
Message-ID: <373836.patch.80c35e346fe7@nixpkgs.nixlore.dev>
In-Reply-To: <373836@nixpkgs.nixlore.dev>
References: <373836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373836/commits/80c35e346fe7c8d2adafbaeccb1820227a802993
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/godotpcktool/package.nix | 34 ++++++++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 pkgs/by-name/go/godotpcktool/package.nix

diff --git a/pkgs/by-name/go/godotpcktool/package.nix b/pkgs/by-name/go/godotpcktool/package.nix
new file mode 100644
index 000000000000..91a94ef596ef
--- /dev/null
+++ b/pkgs/by-name/go/godotpcktool/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "godotpcktool";
+  version = "2.1";
+
+  src = fetchFromGitHub {
+    owner = "hhyyrylainen";
+    repo = "GodotPckTool";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jQ6LypQEz7r04lS4Zmu0EvpV/IYM79pmUlaykVUd+po=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Standalone tool for extracting and creating Godot .pck files";
+    homepage = "https://github.com/hhyyrylainen/GodotPckTool";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambossmann ];
+    mainProgram = "godotpcktool";
+    platforms = lib.platforms.linux;
+  };
+})
