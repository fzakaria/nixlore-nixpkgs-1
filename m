From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] ntpd-rs: migrate to by-name
Date: Mon, 15 Jul 2024 17:58:17 +0000
Message-ID: <327441.patch.263f99457e67@nixpkgs.nixlore.dev>
In-Reply-To: <327441@nixpkgs.nixlore.dev>
References: <327441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327441/commits/263f99457e67a803f68b41d308f927ac989008ec
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nt/ntpd-rs/package.nix       | 83 +++++++++++++++++++++++
 pkgs/tools/networking/ntpd-rs/default.nix | 83 -----------------------
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 83 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/nt/ntpd-rs/package.nix
 delete mode 100644 pkgs/tools/networking/ntpd-rs/default.nix

diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
new file mode 100644
index 000000000000..f2e0a8299ec3
--- /dev/null
+++ b/pkgs/by-name/nt/ntpd-rs/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  ntpd-rs,
+  installShellFiles,
+  darwin,
+  pandoc,
+  nixosTests,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "ntpd-rs";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "pendulum-project";
+    repo = "ntpd-rs";
+    rev = "v${version}";
+    hash = "sha256-yIX9RD1xqkFoxDt82wnKfQR3z/vLA0I5/cptaIgSNjw=";
+  };
+
+  cargoHash = "sha256-NRFmb9rZVbd0qYKIkslT4TcbC/aD4QhAjm2GA4BvReY=";
+
+  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk_11_0.frameworks.Security ];
+  nativeBuildInputs = [
+    pandoc
+    installShellFiles
+  ];
+
+  postPatch = ''
+    substituteInPlace utils/generate-man.sh \
+      --replace-fail 'utils/pandoc.sh' 'pandoc'
+  '';
+
+  postBuild = ''
+    source utils/generate-man.sh
+  '';
+
+  checkFlags = [
+    # doesn't find the testca
+    "--skip=daemon::keyexchange::tests"
+  ];
+
+  postInstall = ''
+    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
+    installManPage docs/precompiled/man/{ntp.toml.5,ntp-ctl.8,ntp-daemon.8,ntp-metrics-exporter.8}
+  '';
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  passthru = {
+    tests = {
+      nixos = lib.optionalAttrs stdenv.isLinux nixosTests.ntpd-rs;
+      version = testers.testVersion {
+        package = ntpd-rs;
+        inherit version;
+      };
+    };
+  };
+
+  meta = {
+    description = "Full-featured implementation of the Network Time Protocol";
+    homepage = "https://tweedegolf.nl/en/pendulum";
+    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${version}/CHANGELOG.md";
+    mainProgram = "ntp-ctl";
+    license = with lib.licenses; [
+      mit # or
+      asl20
+    ];
+    maintainers = with lib.maintainers; [
+      fpletz
+      getchoo
+    ];
+    # note: Undefined symbols for architecture x86_64: "_ntp_adjtime"
+    broken = stdenv.isDarwin && stdenv.isx86_64;
+  };
+}
diff --git a/pkgs/tools/networking/ntpd-rs/default.nix b/pkgs/tools/networking/ntpd-rs/default.nix
deleted file mode 100644
index f2e0a8299ec3..000000000000
--- a/pkgs/tools/networking/ntpd-rs/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  lib,
-  stdenv,
-  rustPlatform,
-  fetchFromGitHub,
-  ntpd-rs,
-  installShellFiles,
-  darwin,
-  pandoc,
-  nixosTests,
-  testers,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "ntpd-rs";
-  version = "1.2.0";
-
-  src = fetchFromGitHub {
-    owner = "pendulum-project";
-    repo = "ntpd-rs";
-    rev = "v${version}";
-    hash = "sha256-yIX9RD1xqkFoxDt82wnKfQR3z/vLA0I5/cptaIgSNjw=";
-  };
-
-  cargoHash = "sha256-NRFmb9rZVbd0qYKIkslT4TcbC/aD4QhAjm2GA4BvReY=";
-
-  buildInputs = lib.optionals stdenv.isDarwin [ darwin.apple_sdk_11_0.frameworks.Security ];
-  nativeBuildInputs = [
-    pandoc
-    installShellFiles
-  ];
-
-  postPatch = ''
-    substituteInPlace utils/generate-man.sh \
-      --replace-fail 'utils/pandoc.sh' 'pandoc'
-  '';
-
-  postBuild = ''
-    source utils/generate-man.sh
-  '';
-
-  checkFlags = [
-    # doesn't find the testca
-    "--skip=daemon::keyexchange::tests"
-  ];
-
-  postInstall = ''
-    install -Dm444 -t $out/lib/systemd/system docs/examples/conf/{ntpd-rs,ntpd-rs-metrics}.service
-    installManPage docs/precompiled/man/{ntp.toml.5,ntp-ctl.8,ntp-daemon.8,ntp-metrics-exporter.8}
-  '';
-
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  passthru = {
-    tests = {
-      nixos = lib.optionalAttrs stdenv.isLinux nixosTests.ntpd-rs;
-      version = testers.testVersion {
-        package = ntpd-rs;
-        inherit version;
-      };
-    };
-  };
-
-  meta = {
-    description = "Full-featured implementation of the Network Time Protocol";
-    homepage = "https://tweedegolf.nl/en/pendulum";
-    changelog = "https://github.com/pendulum-project/ntpd-rs/blob/v${version}/CHANGELOG.md";
-    mainProgram = "ntp-ctl";
-    license = with lib.licenses; [
-      mit # or
-      asl20
-    ];
-    maintainers = with lib.maintainers; [
-      fpletz
-      getchoo
-    ];
-    # note: Undefined symbols for architecture x86_64: "_ntp_adjtime"
-    broken = stdenv.isDarwin && stdenv.isx86_64;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9b5f247583ca..ef954c6df164 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1940,8 +1940,6 @@ with pkgs;
 
   npm-check-updates = callPackage ../tools/package-management/npm-check-updates { };
 
-  ntpd-rs = darwin.apple_sdk_11_0.callPackage ../tools/networking/ntpd-rs { };
-
   ocs-url = libsForQt5.callPackage ../tools/misc/ocs-url { };
 
   openbugs = pkgsi686Linux.callPackage ../applications/science/machine-learning/openbugs { };
