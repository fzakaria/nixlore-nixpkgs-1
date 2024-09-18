From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niimath: init at 1.0.20240905
Date: Wed, 18 Sep 2024 15:08:53 +0000
Message-ID: <342822.patch.1ce786273add@nixpkgs.nixlore.dev>
In-Reply-To: <342822@nixpkgs.nixlore.dev>
References: <342822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342822/commits/1ce786273addfdb330bc791a3a7f20022a238dcc
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niimath/package.nix | 60 +++++++++++++++++++++++++++++
 1 file changed, 60 insertions(+)
 create mode 100644 pkgs/by-name/ni/niimath/package.nix

diff --git a/pkgs/by-name/ni/niimath/package.nix b/pkgs/by-name/ni/niimath/package.nix
new file mode 100644
index 000000000000..b94fcb7b1fdf
--- /dev/null
+++ b/pkgs/by-name/ni/niimath/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  coreutils,
+  git,
+  zlib,
+}:
+
+let
+  niimathTestsSrc = fetchFromGitHub {
+    owner = "rordenlab";
+    repo = "niimath_tests";
+    rev = "e482edf54fb5bea6e08047ba731600d26925d493";
+    hash = "sha256-FC9NHogt4Cmq7/9mao12LN7du9CoXVnonkwhafIpIQo=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "niimath";
+  version = "1.0.20240905";
+
+  src = fetchFromGitHub {
+    owner = "rordenlab";
+    repo = "niimath";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-3XgB4q0HXLo9rEQBzC+2dxN81r9n8kkj2OC5d+WFmEs=";
+  };
+
+  postPatch = ''
+    cp -r ${niimathTestsSrc} niimath_tests
+    chmod -R +w niimath_tests
+    patchShebangs niimath_tests/canonical_test.sh
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+  ];
+
+  buildInputs = [ zlib ];
+
+  cmakeFlags = [ "-DZLIB_IMPLEMENTATION=System" ];
+
+  doCheck = true;
+  checkPhase = ''
+    PATH=bin:$PATH ../niimath_tests/canonical_test.sh
+  '';
+  nativeCheckInputs = [ coreutils ];
+
+  meta = {
+    description = "Open-source clone of fslmaths";
+    homepage = "https://github.com/rordenlab/niimath";
+    changelog = "https://github.com/rordenlab/niimath/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.bsd2;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+    mainProgram = "niimath";
+    platforms = lib.platforms.all;
+  };
+})
