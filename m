From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] bottom: migrate to by-name
Date: Sat, 30 Nov 2024 21:56:22 +0000
Message-ID: <360568.patch.f0feb1bb38a0@nixpkgs.nixlore.dev>
In-Reply-To: <360568@nixpkgs.nixlore.dev>
References: <360568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360568/commits/f0feb1bb38a09a27dcf71394525119ba1c429078
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bottom/package.nix   | 59 ++++++++++++++++++++++++++++
 pkgs/tools/system/bottom/default.nix | 59 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 -
 3 files changed, 59 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/bo/bottom/package.nix
 delete mode 100644 pkgs/tools/system/bottom/default.nix

diff --git a/pkgs/by-name/bo/bottom/package.nix b/pkgs/by-name/bo/bottom/package.nix
new file mode 100644
index 000000000000..915f8f0d3465
--- /dev/null
+++ b/pkgs/by-name/bo/bottom/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  installShellFiles,
+  stdenv,
+  apple-sdk_11,
+  bottom,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "bottom";
+  version = "0.10.2";
+
+  src = fetchFromGitHub {
+    owner = "ClementTsang";
+    repo = pname;
+    rev = version;
+    hash = "sha256-hm0Xfd/iW+431HflvZErjzeZtSdXVb/ReoNIeETJ5Ik=";
+  };
+
+  cargoHash = "sha256-FQbJx6ijX8kE4qxT7OQ7FwxLKJB5/moTKhBK0bfvBas=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_11
+  ];
+
+  doCheck = false;
+
+  postInstall = ''
+    installManPage target/tmp/bottom/manpage/btm.1
+    installShellCompletion \
+      target/tmp/bottom/completion/btm.{bash,fish} \
+      --zsh target/tmp/bottom/completion/_btm
+
+    install -Dm444 desktop/bottom.desktop -t $out/share/applications
+  '';
+
+  BTM_GENERATE = true;
+
+  passthru.tests.version = testers.testVersion {
+    package = bottom;
+  };
+
+  meta = with lib; {
+    description = "Cross-platform graphical process/system monitor with a customizable interface";
+    homepage = "https://github.com/ClementTsang/bottom";
+    changelog = "https://github.com/ClementTsang/bottom/blob/${version}/CHANGELOG.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      berbiche
+      figsoda
+    ];
+    mainProgram = "btm";
+  };
+}
diff --git a/pkgs/tools/system/bottom/default.nix b/pkgs/tools/system/bottom/default.nix
deleted file mode 100644
index 915f8f0d3465..000000000000
--- a/pkgs/tools/system/bottom/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  installShellFiles,
-  stdenv,
-  apple-sdk_11,
-  bottom,
-  testers,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "bottom";
-  version = "0.10.2";
-
-  src = fetchFromGitHub {
-    owner = "ClementTsang";
-    repo = pname;
-    rev = version;
-    hash = "sha256-hm0Xfd/iW+431HflvZErjzeZtSdXVb/ReoNIeETJ5Ik=";
-  };
-
-  cargoHash = "sha256-FQbJx6ijX8kE4qxT7OQ7FwxLKJB5/moTKhBK0bfvBas=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
-    apple-sdk_11
-  ];
-
-  doCheck = false;
-
-  postInstall = ''
-    installManPage target/tmp/bottom/manpage/btm.1
-    installShellCompletion \
-      target/tmp/bottom/completion/btm.{bash,fish} \
-      --zsh target/tmp/bottom/completion/_btm
-
-    install -Dm444 desktop/bottom.desktop -t $out/share/applications
-  '';
-
-  BTM_GENERATE = true;
-
-  passthru.tests.version = testers.testVersion {
-    package = bottom;
-  };
-
-  meta = with lib; {
-    description = "Cross-platform graphical process/system monitor with a customizable interface";
-    homepage = "https://github.com/ClementTsang/bottom";
-    changelog = "https://github.com/ClementTsang/bottom/blob/${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      berbiche
-      figsoda
-    ];
-    mainProgram = "btm";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index eed1f408efee..6394576ab6db 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18810,8 +18810,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
 
-  bottom = callPackage ../tools/system/bottom { };
-
   cagebreak = callPackage ../applications/window-managers/cagebreak {
     wlroots = wlroots_0_17;
   };
