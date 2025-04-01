From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] highctidh: init at 1.0.2025051200
Date: Tue, 01 Apr 2025 16:57:15 +0000
Message-ID: <395228.patch.3555358f9bd1@nixpkgs.nixlore.dev>
In-Reply-To: <395228@nixpkgs.nixlore.dev>
References: <395228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395228/commits/3555358f9bd1e9b590adef4532ad31d38b07a6b7
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highctidh/package.nix | 51 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  5 +++
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/hi/highctidh/package.nix

diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
new file mode 100644
index 000000000000..054ed725e12f
--- /dev/null
+++ b/pkgs/by-name/hi/highctidh/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchgit,
+  fieldSize ? 2048,
+  lib,
+  stdenv,
+  useAssemblyBackendIfAvailable ? true,
+}:
+let
+  filename = "libhighctidh_${toString fieldSize}.so";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libhighctidh_${toString fieldSize}";
+  version = "1.0.2025051200";
+
+  src = fetchgit {
+    url = "https://codeberg.org/vula/highctidh.git";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wGJv9UHAFfCOpTrr8THVk0DC+JUtj3gYYOf6o3EaSqg=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src";
+
+  buildFlags = [ filename ];
+
+  doCheck = true;
+  checkTarget = lib.concatStringsSep " " [
+    "testrandom"
+    "test${toString fieldSize}"
+  ];
+
+  installPhase = ''
+    $preInstall
+
+    mkdir -p $out/include/libhighctidh
+    cp *.h $out/include/libhighctidh
+
+    mkdir -p $out/lib
+    cp ${filename} $out/lib
+
+    $postInstall
+  '';
+
+  env.${if useAssemblyBackendIfAvailable then null else "HIGHCTIDH_PORTABLE"} = "1";
+
+  meta = with lib; {
+    homepage = "https://codeberg.org/vula/highctidh";
+    description = "high-ctidh fork as a portable shared library";
+    maintainers = with maintainers; [ mightyiam ];
+    license = licenses.publicDomain;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fd0d5c8acd75..0faaa487f89b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8475,6 +8475,11 @@ with pkgs;
 
   herqq = libsForQt5.callPackage ../development/libraries/herqq { };
 
+  highctidh_511 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 511; };
+  highctidh_512 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 512; };
+  highctidh_1024 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 1024; };
+  highctidh_2048 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 2048; };
+
   highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
 
   hivex = callPackage ../development/libraries/hivex {
