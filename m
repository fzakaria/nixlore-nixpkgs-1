From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] c-siphash: init at 1.1.0
Date: Sun, 02 Mar 2025 18:07:00 +0000
Message-ID: <386440.patch.6abfccb7dde3@nixpkgs.nixlore.dev>
In-Reply-To: <386440@nixpkgs.nixlore.dev>
References: <386440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386440/commits/6abfccb7dde317a2343e1b671605b7ad93aa7958
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/c-/c-siphash/package.nix | 43 +++++++++++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/by-name/c-/c-siphash/package.nix

diff --git a/pkgs/by-name/c-/c-siphash/package.nix b/pkgs/by-name/c-/c-siphash/package.nix
new file mode 100644
index 000000000000..442d863c710c
--- /dev/null
+++ b/pkgs/by-name/c-/c-siphash/package.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchpatch,
+  meson,
+  pkg-config,
+  ninja,
+  c-stdaux,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "c-siphash";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "c-util";
+    repo = "c-siphash";
+    tag = "v${version}";
+    hash = "sha256-S5eAlLR6p0Tpd6aYPGGGOH1sCGOyflVyhICi2pYt/8U=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    pkg-config
+    ninja
+  ];
+
+  propagatedBuildInputs = [ c-stdaux ];
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://github.com/c-util/c-siphash";
+    description = "Streaming-capable SipHash Implementation";
+    changelog = "https://github.com/c-util/c-siphash/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      asl20
+      lgpl2Plus
+    ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
