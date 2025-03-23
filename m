From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] afsctool: Migrate to by-name
Date: Sun, 23 Mar 2025 23:40:59 +0000
Message-ID: <392554.patch.9f65bd20eb1f@nixpkgs.nixlore.dev>
In-Reply-To: <392554@nixpkgs.nixlore.dev>
References: <392554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392554/commits/9f65bd20eb1f8ae88aad56478c4a80d37e6ac313
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/af/afsctool/default.nix | 40 ++++++++++++++++++++++++++++
 pkgs/by-name/af/afsctool/package.nix | 40 ++++++++++++++++++++++++++++
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/af/afsctool/default.nix
 create mode 100644 pkgs/by-name/af/afsctool/package.nix

diff --git a/pkgs/by-name/af/afsctool/default.nix b/pkgs/by-name/af/afsctool/default.nix
new file mode 100644
index 000000000000..4ebcd4e1da67
--- /dev/null
+++ b/pkgs/by-name/af/afsctool/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  git,
+  zlib,
+  sparsehash,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "afsctool";
+  version = "1.7.3";
+
+  src = fetchFromGitHub {
+    owner = "RJVB";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    git
+  ];
+  buildInputs = [
+    zlib
+    sparsehash
+  ];
+
+  meta = with lib; {
+    description = "Utility that allows end-users to leverage HFS+/APFS compression";
+    license = licenses.unfree;
+    maintainers = [ maintainers.viraptor ];
+    platforms = platforms.darwin;
+    homepage = "https://github.com/RJVB/afsctool";
+  };
+}
diff --git a/pkgs/by-name/af/afsctool/package.nix b/pkgs/by-name/af/afsctool/package.nix
new file mode 100644
index 000000000000..4ebcd4e1da67
--- /dev/null
+++ b/pkgs/by-name/af/afsctool/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  git,
+  zlib,
+  sparsehash,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "afsctool";
+  version = "1.7.3";
+
+  src = fetchFromGitHub {
+    owner = "RJVB";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-cZ0P9cygj+5GgkDRpQk7P9z8zh087fpVfrYXMRRVUAI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    cmake
+    git
+  ];
+  buildInputs = [
+    zlib
+    sparsehash
+  ];
+
+  meta = with lib; {
+    description = "Utility that allows end-users to leverage HFS+/APFS compression";
+    license = licenses.unfree;
+    maintainers = [ maintainers.viraptor ];
+    platforms = platforms.darwin;
+    homepage = "https://github.com/RJVB/afsctool";
+  };
+}
