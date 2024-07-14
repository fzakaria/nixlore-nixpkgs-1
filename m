From: "tahanonu" <tochipreciousahan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaml-filter: init at 0.2.0
Date: Sun, 14 Jul 2024 18:01:21 +0000
Message-ID: <327164.patch.9e00289e5635@nixpkgs.nixlore.dev>
In-Reply-To: <327164@nixpkgs.nixlore.dev>
References: <327164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327164/commits/9e00289e5635ed3ccb054b3f2f920f6991eb2874
X-GitHub-Login: Tochiaha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/OpenSCAP/yaml-filter/releases/tag/v0.2.0
---
 pkgs/by-name/ya/yaml-filter/package.nix | 36 +++++++++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/ya/yaml-filter/package.nix

diff --git a/pkgs/by-name/ya/yaml-filter/package.nix b/pkgs/by-name/ya/yaml-filter/package.nix
new file mode 100644
index 000000000000..1f7f19b9ddef
--- /dev/null
+++ b/pkgs/by-name/ya/yaml-filter/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  libyaml,
+  pkg-config,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "yaml-filter";
+  version = "0.2.0";
+
+  src = fetchFromGitHub {
+    owner = "OpenSCAP";
+    repo = "yaml-filter";
+    rev = "v${version}";
+    hash = "sha256-HDHjOapMFjuDcWW5+opKD2tllbwz4YBw/EI4W7Wf/6g=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [ libyaml ];
+
+  meta = {
+    description = "YAML document filtering for libyaml";
+    homepage = "https://github.com/OpenSCAP/yaml-filter";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ tochiaha ];
+    mainProgram = "yamlp";
+    platforms = lib.platforms.all;
+  };
+}
