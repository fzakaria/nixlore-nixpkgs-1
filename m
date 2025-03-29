From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highctidh: init at 1.0.2025051200
Date: Sat, 29 Mar 2025 11:34:12 +0000
Message-ID: <394284.patch.0b66c45698e7@nixpkgs.nixlore.dev>
In-Reply-To: <394284@nixpkgs.nixlore.dev>
References: <394284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394284/commits/0b66c45698e7f08f5fb45b84630db4db30a0e187
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highctidh/package.nix | 65 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  8 ++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/hi/highctidh/package.nix

diff --git a/pkgs/by-name/hi/highctidh/package.nix b/pkgs/by-name/hi/highctidh/package.nix
new file mode 100644
index 000000000000..6947723ba3d8
--- /dev/null
+++ b/pkgs/by-name/hi/highctidh/package.nix
@@ -0,0 +1,65 @@
+{
+  fetchFromCodeberg,
+  fieldSize ? 2048,
+  lib,
+  stdenv,
+  useAssemblyBackendIfAvailable ? true,
+  nix-update-script,
+}:
+let
+  filename = "libhighctidh_${toString fieldSize}.so";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "libhighctidh_${toString fieldSize}";
+  version = "1.0.2025051200";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchFromCodeberg {
+    owner = "vula";
+    repo = "highctidh";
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
+  env =
+    lib.optionalAttrs (!useAssemblyBackendIfAvailable) {
+      HIGHCTIDH_PORTABLE = "1";
+    }
+    // lib.optionalAttrs stdenv.cc.isGNU {
+      NIX_CFLAGS_COMPILE = "-Wno-error=maybe-uninitialized";
+    };
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://codeberg.org/vula/highctidh";
+    description = "high-ctidh fork as a portable shared library";
+    maintainers = with lib.maintainers; [ mightyiam ];
+    license = lib.licenses.publicDomain;
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fc4fc4613be1..e12df8b94cf3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5819,6 +5819,14 @@ with pkgs;
     withIcu = true;
   };
 
+  highctidh_511 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 511; };
+
+  highctidh_512 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 512; };
+
+  highctidh_1024 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 1024; };
+
+  highctidh_2048 = callPackage ../by-name/hi/highctidh/package.nix { fieldSize = 2048; };
+
   highfive-mpi = highfive.override { hdf5 = hdf5-mpi; };
 
   hunspellDicts = recurseIntoAttrs (callPackages ../by-name/hu/hunspell/dictionaries.nix { });
