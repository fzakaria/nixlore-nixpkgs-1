From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bandwhich: move to by-name
Date: Mon, 18 Nov 2024 11:54:09 +0000
Message-ID: <356934.patch.a18cb85d6dca@nixpkgs.nixlore.dev>
In-Reply-To: <356934@nixpkgs.nixlore.dev>
References: <356934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356934/commits/a18cb85d6dca3f22a564170770743c8649186f5f
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bandwhich/package.nix       | 68 +++++++++++++++++++++
 pkgs/tools/networking/bandwhich/default.nix | 67 --------------------
 pkgs/top-level/all-packages.nix             |  4 --
 3 files changed, 68 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/by-name/ba/bandwhich/package.nix
 delete mode 100644 pkgs/tools/networking/bandwhich/default.nix

diff --git a/pkgs/by-name/ba/bandwhich/package.nix b/pkgs/by-name/ba/bandwhich/package.nix
new file mode 100644
index 000000000000..ded6885a248e
--- /dev/null
+++ b/pkgs/by-name/ba/bandwhich/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+
+  darwin,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bandwhich";
+  version = "0.23.0";
+
+  src = fetchFromGitHub {
+    owner = "imsnif";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-8PUtlhy8rsQw3TqgpxWiVettGhncHetWCZcrDXjsR5M=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-E0K0DEL3AaXrQcvbQO2yo+IcPBnMapJTF77jyL1VJxc=";
+
+  checkFlags = [
+    # failing in upstream CI
+    "--skip=tests::cases::ui::layout_under_50_width_under_50_height"
+  ];
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Security;
+
+  # 10 passed; 47 failed https://hydra.nixos.org/build/148943783/nixlog/1
+  doCheck = !stdenv.hostPlatform.isDarwin;
+
+  preConfigure = ''
+    export BANDWHICH_GEN_DIR=_shell-files
+    mkdir -p $BANDWHICH_GEN_DIR
+  '';
+
+  postInstall = ''
+    installManPage $BANDWHICH_GEN_DIR/bandwhich.1
+
+    installShellCompletion $BANDWHICH_GEN_DIR/bandwhich.{bash,fish} \
+      --zsh $BANDWHICH_GEN_DIR/_bandwhich
+  '';
+
+  meta = with lib; {
+    description = "CLI utility for displaying current network utilization";
+    longDescription = ''
+      bandwhich sniffs a given network interface and records IP packet size, cross
+      referencing it with the /proc filesystem on linux or lsof on MacOS. It is
+      responsive to the terminal window size, displaying less info if there is
+      no room for it. It will also attempt to resolve ips to their host name in
+      the background using reverse DNS on a best effort basis.
+    '';
+    homepage = "https://github.com/imsnif/bandwhich";
+    changelog = "https://github.com/imsnif/bandwhich/blob/${src.rev}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      Br1ght0ne
+      figsoda
+    ];
+    platforms = platforms.unix;
+    mainProgram = "bandwhich";
+  };
+}
diff --git a/pkgs/tools/networking/bandwhich/default.nix b/pkgs/tools/networking/bandwhich/default.nix
deleted file mode 100644
index 181c86ca8669..000000000000
--- a/pkgs/tools/networking/bandwhich/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  Security,
-  installShellFiles,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "bandwhich";
-  version = "0.23.0";
-
-  src = fetchFromGitHub {
-    owner = "imsnif";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-8PUtlhy8rsQw3TqgpxWiVettGhncHetWCZcrDXjsR5M=";
-  };
-
-  useFetchCargoVendor = true;
-  cargoHash = "sha256-E0K0DEL3AaXrQcvbQO2yo+IcPBnMapJTF77jyL1VJxc=";
-
-  checkFlags = [
-    # failing in upstream CI
-    "--skip=tests::cases::ui::layout_under_50_width_under_50_height"
-  ];
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  # 10 passed; 47 failed https://hydra.nixos.org/build/148943783/nixlog/1
-  doCheck = !stdenv.hostPlatform.isDarwin;
-
-  preConfigure = ''
-    export BANDWHICH_GEN_DIR=_shell-files
-    mkdir -p $BANDWHICH_GEN_DIR
-  '';
-
-  postInstall = ''
-    installManPage $BANDWHICH_GEN_DIR/bandwhich.1
-
-    installShellCompletion $BANDWHICH_GEN_DIR/bandwhich.{bash,fish} \
-      --zsh $BANDWHICH_GEN_DIR/_bandwhich
-  '';
-
-  meta = with lib; {
-    description = "CLI utility for displaying current network utilization";
-    longDescription = ''
-      bandwhich sniffs a given network interface and records IP packet size, cross
-      referencing it with the /proc filesystem on linux or lsof on MacOS. It is
-      responsive to the terminal window size, displaying less info if there is
-      no room for it. It will also attempt to resolve ips to their host name in
-      the background using reverse DNS on a best effort basis.
-    '';
-    homepage = "https://github.com/imsnif/bandwhich";
-    changelog = "https://github.com/imsnif/bandwhich/blob/${src.rev}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      Br1ght0ne
-      figsoda
-    ];
-    platforms = platforms.unix;
-    mainProgram = "bandwhich";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0734f779f0aa..b635af5cbf69 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1992,10 +1992,6 @@ with pkgs;
     libssl = openssl;
   };
 
-  bandwhich = callPackage ../tools/networking/bandwhich {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   base16-builder = callPackage ../misc/base16-builder { };
 
   babelfish = callPackage ../shells/fish/babelfish.nix { };
