From: "David Cox" <david@integrated-reasoning.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] papilo: init at 2.3.0
Date: Sun, 10 Dec 2023 08:21:12 +0000
Message-ID: <273295.patch.06ce1d333091@nixpkgs.nixlore.dev>
In-Reply-To: <273295@nixpkgs.nixlore.dev>
References: <273295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273295/commits/06ce1d333091a55bcace79117e213ad995bf8153
X-GitHub-Login: david-r-cox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/papilo/package.nix | 48 ++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/pa/papilo/package.nix

diff --git a/pkgs/by-name/pa/papilo/package.nix b/pkgs/by-name/pa/papilo/package.nix
new file mode 100644
index 000000000000..2e9e6b348de1
--- /dev/null
+++ b/pkgs/by-name/pa/papilo/package.nix
@@ -0,0 +1,48 @@
+{
+  blas,
+  boost,
+  cmake,
+  fetchFromGitHub,
+  gfortran12,
+  lib,
+  stdenv,
+  tbb,
+  zlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "papilo";
+  version = "2.3.0";
+
+  src = fetchFromGitHub {
+    owner = "scipopt";
+    repo = "papilo";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-rB8kRyBxd+zn3XFueTQoN16jbFpXMvneqatQm8Hh2Hg=";
+  };
+
+  buildInputs = [
+    blas
+    boost
+    cmake
+    gfortran12
+    zlib
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  propagatedBuildInputs = [ tbb ];
+
+  strictDeps = true;
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://scipopt.org/";
+    description = "Parallel Presolve for Integer and Linear Optimization";
+    license = with lib.licenses; [ lgpl3Plus ];
+    mainProgram = "papilo";
+    maintainers = with lib.maintainers; [ david-r-cox ];
+    platforms = lib.platforms.unix;
+  };
+})
