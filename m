From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ckdl: init at 1.0
Date: Tue, 21 Jan 2025 12:14:09 +0000
Message-ID: <375516.patch.83b9221ff380@nixpkgs.nixlore.dev>
In-Reply-To: <375516@nixpkgs.nixlore.dev>
References: <375516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375516/commits/83b9221ff3804df6de2096b010d1ba2a4d7e37bc
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ck/ckdl/package.nix | 53 ++++++++++++++++++++++++++++++++
 1 file changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/ck/ckdl/package.nix

diff --git a/pkgs/by-name/ck/ckdl/package.nix b/pkgs/by-name/ck/ckdl/package.nix
new file mode 100644
index 000000000000..90c8ce64a328
--- /dev/null
+++ b/pkgs/by-name/ck/ckdl/package.nix
@@ -0,0 +1,53 @@
+{ pkgs, lib, cmake, ninja, sphinx, python3Packages, ... }:
+
+pkgs.stdenv.mkDerivation {
+  pname = "ckdl";
+  version = "1.0";
+
+  src = pkgs.fetchFromGitHub {
+    owner = "tjol";
+    repo = "ckdl";
+    tag = "1.0";
+    hash = "sha256-qEfRZzoUQZ8umdWgx+N4msjPBbuwDtkN1kNDfZicRjY=";
+  };
+
+  outputs = [ "bin" "dev" "lib" "doc" "out" ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    sphinx
+    python3Packages.furo
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTS" true)
+  ];
+
+  postPatch = ''
+    cd doc
+    make singlehtml
+    mkdir -p $doc/share/doc
+    mv _build/singlehtml $doc/share/doc/ckdl
+
+    cd ..
+  '';
+
+  postInstall = ''
+    mkdir -p $bin/bin
+
+    # some tools that are important for debugging.
+    # idk why they are not copied to bin by cmake, but I’m too tired to figure it out
+    install src/utils/ckdl-tokenize $bin/bin
+    install src/utils/ckdl-parse-events $bin/bin
+    install src/utils/ckdl-cat $bin/bin
+    touch $out
+  '';
+
+
+  meta = {
+    description = "ckdl is a C (C11) library that implements reading and writing the KDL Document Language.";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+}
