From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] authoscope: move to pkgs/by-name
Date: Sun, 05 Jan 2025 20:58:01 +0000
Message-ID: <371250.patch.5fd77b8b0619@nixpkgs.nixlore.dev>
In-Reply-To: <371250@nixpkgs.nixlore.dev>
References: <371250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371250/commits/5fd77b8b06198cfd2ee37491dd913a03a4e4dde2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/authoscope/package.nix     | 59 ++++++++++++++++++++++
 pkgs/tools/security/authoscope/default.nix | 55 --------------------
 pkgs/top-level/all-packages.nix            |  4 --
 3 files changed, 59 insertions(+), 59 deletions(-)
 create mode 100644 pkgs/by-name/au/authoscope/package.nix
 delete mode 100644 pkgs/tools/security/authoscope/default.nix

diff --git a/pkgs/by-name/au/authoscope/package.nix b/pkgs/by-name/au/authoscope/package.nix
new file mode 100644
index 000000000000..3cd61f98fb21
--- /dev/null
+++ b/pkgs/by-name/au/authoscope/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  darwin,
+  fetchFromGitHub,
+  installShellFiles,
+  libcap,
+  nix-update-script,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  zlib,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "authoscope";
+  version = "0.8.1";
+
+  src = fetchFromGitHub {
+    owner = "kpcyrd";
+    repo = "authoscope";
+    tag = "v${version}";
+    hash = "sha256-SKgb/N249s0+Rb59moBT/MeFb4zAAElCMQJto0diyUk=";
+  };
+
+  cargoHash = "sha256-rSHuKy86iJNLAKSVcb7fn7A/cc75EOc97jGI14EaC6k=";
+
+  nativeBuildInputs = [
+    installShellFiles
+    pkg-config
+  ];
+
+  buildInputs =
+    [
+      libcap
+      zlib
+      openssl
+    ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin [
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  postInstall = ''
+    installManPage docs/${pname}.1
+  '';
+
+  # Tests requires access to httpin.org
+  doCheck = false;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Scriptable network authentication cracker";
+    homepage = "https://github.com/kpcyrd/authoscope";
+    changelog = "https://github.com/kpcyrd/authoscope/releases/tag/v${version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/tools/security/authoscope/default.nix b/pkgs/tools/security/authoscope/default.nix
deleted file mode 100644
index d1f1ebdbdf84..000000000000
--- a/pkgs/tools/security/authoscope/default.nix
+++ /dev/null
@@ -1,55 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  installShellFiles,
-  libcap,
-  nix-update-script,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  Security,
-  zlib,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "authoscope";
-  version = "0.8.1";
-
-  src = fetchFromGitHub {
-    owner = "kpcyrd";
-    repo = "authoscope";
-    tag = "v${version}";
-    hash = "sha256-SKgb/N249s0+Rb59moBT/MeFb4zAAElCMQJto0diyUk=";
-  };
-
-  cargoHash = "sha256-rSHuKy86iJNLAKSVcb7fn7A/cc75EOc97jGI14EaC6k=";
-
-  nativeBuildInputs = [
-    installShellFiles
-    pkg-config
-  ];
-
-  buildInputs = [
-    libcap
-    zlib
-    openssl
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Security;
-
-  postInstall = ''
-    installManPage docs/${pname}.1
-  '';
-
-  # Tests requires access to httpin.org
-  doCheck = false;
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Scriptable network authentication cracker";
-    homepage = "https://github.com/kpcyrd/authoscope";
-    changelog = "https://github.com/kpcyrd/authoscope/releases/tag/v${version}";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3327d4a79f0b..ee1d200cb4ca 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1948,10 +1948,6 @@ with pkgs;
     buildGoModule = buildGo123Module;
   };
 
-  authoscope = callPackage ../tools/security/authoscope {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   avahi = callPackage ../development/libraries/avahi { };
 
   avahi-compat = callPackage ../development/libraries/avahi {
