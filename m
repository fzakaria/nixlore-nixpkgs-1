From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] sonic-server: migrate to pkgs/by-name, format with nixfmt-rfc-style
Date: Tue, 17 Sep 2024 20:07:15 +0000
Message-ID: <342625.patch.076aa0be1bfa@nixpkgs.nixlore.dev>
In-Reply-To: <342625@nixpkgs.nixlore.dev>
References: <342625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342625/commits/076aa0be1bfa696063a76be4dd67d0c74c120777
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonic-server/package.nix     | 71 ++++++++++++++++++++
 pkgs/servers/search/sonic-server/default.nix | 67 ------------------
 pkgs/top-level/all-packages.nix              |  2 -
 3 files changed, 71 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/so/sonic-server/package.nix
 delete mode 100644 pkgs/servers/search/sonic-server/default.nix

diff --git a/pkgs/by-name/so/sonic-server/package.nix b/pkgs/by-name/so/sonic-server/package.nix
new file mode 100644
index 000000000000..62857f464dfc
--- /dev/null
+++ b/pkgs/by-name/so/sonic-server/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  nix-update-script,
+  nixosTests,
+  rustPlatform,
+  sonic-server,
+  testers,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sonic-server";
+  version = "1.4.9";
+
+  src = fetchFromGitHub {
+    owner = "valeriansaliou";
+    repo = "sonic";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-PTujR3ciLRvbpiqStNMx3W5fkUdW2dsGmCj/iFRTKJM=";
+  };
+
+  cargoHash = "sha256-bH9u38gvH6QEySQ3XFXEHBiSqKKtB+kjcZRLjx4Z6XM=";
+
+  nativeBuildInputs = [
+    rustPlatform.bindgenHook
+  ];
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-faligned-allocation";
+
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace-fail "./config.cfg" "$out/etc/sonic/config.cfg"
+  '';
+
+  postInstall = ''
+    install -Dm444 -t $out/etc/sonic config.cfg
+    install -Dm444 -t $out/lib/systemd/system debian/sonic.service
+
+    substituteInPlace $out/lib/systemd/system/sonic.service \
+      --replace-fail /usr/bin/sonic $out/bin/sonic \
+      --replace-fail /etc/sonic.cfg $out/etc/sonic/config.cfg
+  '';
+
+  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
+  doCheck = false;
+
+  passthru = {
+    tests = {
+      inherit (nixosTests) sonic-server;
+      version = testers.testVersion {
+        command = "sonic --version";
+        package = sonic-server;
+      };
+    };
+    updateScript = nix-update-script { };
+  };
+
+  meta = with lib; {
+    description = "Fast, lightweight and schema-less search backend";
+    homepage = "https://github.com/valeriansaliou/sonic";
+    changelog = "https://github.com/valeriansaliou/sonic/releases/tag/v${version}";
+    license = licenses.mpl20;
+    platforms = platforms.unix;
+    mainProgram = "sonic";
+    maintainers = with maintainers; [
+      pleshevskiy
+      anthonyroussel
+    ];
+  };
+}
diff --git a/pkgs/servers/search/sonic-server/default.nix b/pkgs/servers/search/sonic-server/default.nix
deleted file mode 100644
index cb5521e9dfe8..000000000000
--- a/pkgs/servers/search/sonic-server/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, nix-update-script
-, nixosTests
-, testers
-, sonic-server
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "sonic-server";
-  version = "1.4.9";
-
-  src = fetchFromGitHub {
-    owner = "valeriansaliou";
-    repo = "sonic";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-PTujR3ciLRvbpiqStNMx3W5fkUdW2dsGmCj/iFRTKJM=";
-  };
-
-  cargoHash = "sha256-bH9u38gvH6QEySQ3XFXEHBiSqKKtB+kjcZRLjx4Z6XM=";
-
-  # Found argument '--test-threads' which wasn't expected, or isn't valid in this context
-  doCheck = false;
-
-  nativeBuildInputs = [
-    rustPlatform.bindgenHook
-  ];
-
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-faligned-allocation";
-
-  postPatch = ''
-    substituteInPlace src/main.rs --replace "./config.cfg" "$out/etc/sonic/config.cfg"
-  '';
-
-  postInstall = ''
-    install -Dm444 -t $out/etc/sonic config.cfg
-    install -Dm444 -t $out/lib/systemd/system debian/sonic.service
-
-    substituteInPlace \
-      $out/lib/systemd/system/sonic.service \
-      --replace /usr/bin/sonic $out/bin/sonic \
-      --replace /etc/sonic.cfg $out/etc/sonic/config.cfg
-  '';
-
-  passthru = {
-    tests = {
-      inherit (nixosTests) sonic-server;
-      version = testers.testVersion {
-        command = "sonic --version";
-        package = sonic-server;
-      };
-    };
-    updateScript = nix-update-script { };
-  };
-
-  meta = with lib; {
-    description = "Fast, lightweight and schema-less search backend";
-    homepage = "https://github.com/valeriansaliou/sonic";
-    changelog = "https://github.com/valeriansaliou/sonic/releases/tag/v${version}";
-    license = licenses.mpl20;
-    platforms = platforms.unix;
-    mainProgram = "sonic";
-    maintainers = with maintainers; [ pleshevskiy anthonyroussel ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f5a5ece5be8..9b57916434ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8315,8 +8315,6 @@ with pkgs;
 
   sbsigntool = callPackage ../tools/security/sbsigntool { };
 
-  sonic-server = callPackage ../servers/search/sonic-server { };
-
   gsmartcontrol = callPackage ../tools/misc/gsmartcontrol { };
 
   gsmlib = callPackage ../development/libraries/gsmlib
