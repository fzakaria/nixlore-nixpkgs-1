From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atomicparsley: Migrate to by-name
Date: Tue, 22 Apr 2025 18:44:36 +0000
Message-ID: <400903.patch.17adefb63f5d@nixpkgs.nixlore.dev>
In-Reply-To: <400903@nixpkgs.nixlore.dev>
References: <400903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400903/commits/17adefb63f5d987fd2c0dd74c9e43bf60be25290
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to new darwin SDK pattern
---
 pkgs/by-name/at/atomicparsley/package.nix  | 55 +++++++++++++++++++++
 pkgs/tools/video/atomicparsley/default.nix | 56 ----------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 55 insertions(+), 60 deletions(-)
 create mode 100644 pkgs/by-name/at/atomicparsley/package.nix
 delete mode 100644 pkgs/tools/video/atomicparsley/default.nix

diff --git a/pkgs/by-name/at/atomicparsley/package.nix b/pkgs/by-name/at/atomicparsley/package.nix
new file mode 100644
index 000000000000..823693975ac0
--- /dev/null
+++ b/pkgs/by-name/at/atomicparsley/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "atomicparsley";
+  version = "20240608.083822.1ed9031";
+
+  src = fetchFromGitHub {
+    owner = "wez";
+    repo = pname;
+    rev = version;
+    sha256 = "sha256-VhrOMpGNMkNNYjcfCqlHI8gdApWr1ThtcxDwQ6gyV/g=";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ zlib ];
+
+  installPhase = ''
+    runHook preInstall
+    install -D AtomicParsley $out/bin/AtomicParsley
+    runHook postInstall
+  '';
+
+  doCheck = true;
+
+  postPatch = ''
+    patchShebangs tests/test.sh
+  '';
+
+  # copying files so that we dont need to patch the test.sh
+  checkPhase = ''
+    (
+    cp AtomicParsley ../tests
+    cd ../tests
+    mkdir tests
+    mv *.mp4 tests
+    ./test.sh
+    )
+  '';
+
+  meta = with lib; {
+    description = "CLI program for reading, parsing and setting metadata into MPEG-4 files";
+    homepage = "https://github.com/wez/atomicparsley";
+    license = licenses.gpl2Plus;
+    platforms = platforms.unix;
+    maintainers = with maintainers; [ pjones ];
+    mainProgram = "AtomicParsley";
+  };
+}
diff --git a/pkgs/tools/video/atomicparsley/default.nix b/pkgs/tools/video/atomicparsley/default.nix
deleted file mode 100644
index 3b5ccde7979e..000000000000
--- a/pkgs/tools/video/atomicparsley/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  zlib,
-  Cocoa,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "atomicparsley";
-  version = "20240608.083822.1ed9031";
-
-  src = fetchFromGitHub {
-    owner = "wez";
-    repo = pname;
-    rev = version;
-    sha256 = "sha256-VhrOMpGNMkNNYjcfCqlHI8gdApWr1ThtcxDwQ6gyV/g=";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ zlib ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ Cocoa ];
-
-  installPhase = ''
-    runHook preInstall
-    install -D AtomicParsley $out/bin/AtomicParsley
-    runHook postInstall
-  '';
-
-  doCheck = true;
-
-  postPatch = ''
-    patchShebangs tests/test.sh
-  '';
-
-  # copying files so that we dont need to patch the test.sh
-  checkPhase = ''
-    (
-    cp AtomicParsley ../tests
-    cd ../tests
-    mkdir tests
-    mv *.mp4 tests
-    ./test.sh
-    )
-  '';
-
-  meta = with lib; {
-    description = "CLI program for reading, parsing and setting metadata into MPEG-4 files";
-    homepage = "https://github.com/wez/atomicparsley";
-    license = licenses.gpl2Plus;
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ pjones ];
-    mainProgram = "AtomicParsley";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e64a670a0ebd..70d7e16fa735 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1713,10 +1713,6 @@ with pkgs;
 
   asymptote = libsForQt5.callPackage ../tools/graphics/asymptote { };
 
-  atomicparsley = callPackage ../tools/video/atomicparsley {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   authelia = callPackage ../servers/authelia {
     buildGoModule = buildGo124Module;
     pnpm = pnpm_10;
