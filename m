From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] pan-bindings: init at unstable-2024-01-19
Date: Thu, 07 Mar 2024 19:48:29 +0000
Message-ID: <294118.patch.9feee8dbe7cd@nixpkgs.nixlore.dev>
In-Reply-To: <294118@nixpkgs.nixlore.dev>
References: <294118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294118/commits/9feee8dbe7cd5625eb5ac00d768b821a2329dddf
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/pan-bindings/default.nix        | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 75 insertions(+)
 create mode 100644 pkgs/development/libraries/pan-bindings/default.nix

diff --git a/pkgs/development/libraries/pan-bindings/default.nix b/pkgs/development/libraries/pan-bindings/default.nix
new file mode 100644
index 000000000000..227446ebc13d
--- /dev/null
+++ b/pkgs/development/libraries/pan-bindings/default.nix
@@ -0,0 +1,73 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, buildGoModule
+, cmake
+, ncurses
+, go
+, cargo
+, rustPlatform
+, asio
+}:
+
+let
+  version = "unstable-2024-01-19";
+  src = fetchFromGitHub {
+    owner = "amdfxlucas";
+    repo = "pan-bindings";
+    rev = "83ddafdd96e86dacce29f0d49902664e0a86c650";
+    hash = "sha256-H1gP8s9tYEczu4OxrrMt1RJyuykRoCF89pl/ndGV8wQ=";
+  };
+  goDeps = (buildGoModule {
+    name = "pan-bindings-goDeps";
+    inherit src version;
+    modRoot = "go";
+    vendorHash = "sha256-GRqv3Sht4i7JnLnOXAEP6J0D1QeHiua7u8sI5ymYfhQ=";
+  }).goModules;
+#  cargoDeps = rustPlatform.fetchCargoTarball {
+#    inherit src;
+#    name = "pan-bindings-cargoDeps";
+#    hash = "sha256-NNfVuS7nNzXy5JbaU4LLU7kAkXMwHo62i/Y/qhZ/JXo=";
+#  };
+in
+
+stdenv.mkDerivation {
+  name = "pan-bindings";
+
+  preBuild = "ls -lah ${goDeps}";
+  inherit src;
+
+#  inherit cargoDeps;
+
+  cmakeFlags = [
+    "-DBUILD_RUST=0"
+  ];
+
+  patchPhase = ''
+    runHook prePatch
+    export HOME=$TMP
+    cp -r --reflink=auto ${goDeps} go/vendor
+    runHook postPatch
+  '';
+
+  buildInputs = [
+    ncurses
+    asio
+  ];
+
+  nativeBuildInputs = [
+#    rustPlatform.cargoSetupHook
+    cargo
+    cmake
+    go
+  ];
+
+  meta = with lib; {
+    description = "SCION PAN Bindings for C, C++, and Python";
+    homepage = "https://github.com/lschulz/pan-bindings";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ matthewcroughan ];
+    mainProgram = "pan-bindings";
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 23635987506e..03603d904eaf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11238,6 +11238,8 @@ with pkgs;
 
   pa_applet = callPackage ../tools/audio/pa-applet { };
 
+  pan-bindings = callPackage ../development/libraries/pan-bindings { };
+
   pandoc-acro = python3Packages.callPackage ../tools/misc/pandoc-acro { };
 
   pandoc-imagine = python3Packages.callPackage ../tools/misc/pandoc-imagine { };
