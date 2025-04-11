From: "Dominic Delabruere" <ddelabru@redhat.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] atracdenc: init at 0-unstable-2025-01-04
Date: Fri, 11 Apr 2025 20:13:56 +0000
Message-ID: <398002.patch.e552172722e8@nixpkgs.nixlore.dev>
In-Reply-To: <398002@nixpkgs.nixlore.dev>
References: <398002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398002/commits/e552172722e832d94966750320b4ab9cc23ea8e9
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atracdenc/package.nix | 35 +++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/at/atracdenc/package.nix

diff --git a/pkgs/by-name/at/atracdenc/package.nix b/pkgs/by-name/at/atracdenc/package.nix
new file mode 100644
index 000000000000..15690fb66c7e
--- /dev/null
+++ b/pkgs/by-name/at/atracdenc/package.nix
@@ -0,0 +1,35 @@
+{
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libsndfile,
+  stdenv,
+}:
+stdenv.mkDerivation {
+  pname = "atracdenc";
+  version = "0-unstable-2025-01-04";
+
+  src = fetchFromGitHub {
+    owner = "dcherednik";
+    repo = "atracdenc";
+    rev = "0fe8e1a0d1a495e41a281f54af31d6713c0de01d";
+    hash = "sha256-Tpg9YOE+UUhNMX2sWZiuM6w4IulYuiwFJFUR9HIMoNU=";
+  };
+
+  buildInputs = [
+    libsndfile
+  ];
+
+  nativeBuildInputs = [
+    cmake
+  ];
+
+  meta = {
+    description = "ATRAC decoder/encoder";
+    license = lib.licenses.lgpl21Plus;
+    homepage = "https://github.com/dcherednik/atracdenc";
+    maintainers = with lib.maintainers; [ ddelabru ];
+    mainProgram = "atracdenc";
+    platforms = lib.platforms.all;
+  };
+}
