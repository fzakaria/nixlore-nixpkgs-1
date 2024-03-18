From: "Hans Baier" <foss@hans-baier.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add pkgs/development/libraries/ffts package
Date: Mon, 18 Mar 2024 04:17:25 +0000
Message-ID: <296816.patch.572aeff05d85@nixpkgs.nixlore.dev>
In-Reply-To: <296816@nixpkgs.nixlore.dev>
References: <296816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296816/commits/572aeff05d8584cbb81f742314f4074ae8d5000e
X-GitHub-Login: hansfbaier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/ffts/default.nix | 31 +++++++++++++++++++++
 1 file changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/ffts/default.nix

diff --git a/pkgs/development/libraries/ffts/default.nix b/pkgs/development/libraries/ffts/default.nix
new file mode 100644
index 000000000000..44b554aba34a
--- /dev/null
+++ b/pkgs/development/libraries/ffts/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, cmake, git, lib, fetchFromGitHub,
+  ... }:
+stdenv.mkDerivation rec {
+  pname = "ffts";
+  version = "0.9.0";
+
+  src = fetchFromGitHub {
+    owner = "anthonix";
+    repo = "ffts";
+    rev = "fe86885ecafd0d16eb122f3212403d1d5a86e24e";
+    hash = "sha256-arBXkEbKGd0y6XpyynUSFQmNs7fndhEK7y1NNZI9MnI=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [ cmake git ];
+  buildInputs = [  ];
+
+  cmakeFlags = [
+    "-DCURRENT_GIT_VERSION=${lib.substring 0 7 src.rev}"
+    "-DENABLE_SHARED=ON"
+    "-Wno-deprecated"
+  ];
+
+  meta = with lib; {
+    description = "The Fastest Fourier Transform in the South";
+    homepage = "http://anthonix.com/ffts";
+    license = licenses.mit;
+    maintainers = with lib.maintainers; [ thoughtpolice hansfbaier ];
+    platforms = lib.platforms.linux;
+  };
+}
