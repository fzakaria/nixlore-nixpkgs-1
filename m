From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] websocat: move to pkgs/by-name
Date: Tue, 03 Dec 2024 10:42:19 +0000
Message-ID: <361419.patch.1d957b2e3acf@nixpkgs.nixlore.dev>
In-Reply-To: <361419@nixpkgs.nixlore.dev>
References: <361419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361419/commits/1d957b2e3acf568e8017c29439f9edb3ed9313ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/websocat/package.nix | 68 ++++++++++++++++++++++++++++
 pkgs/tools/misc/websocat/default.nix | 68 ----------------------------
 pkgs/top-level/all-packages.nix      |  4 --
 3 files changed, 68 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/we/websocat/package.nix
 delete mode 100644 pkgs/tools/misc/websocat/default.nix

diff --git a/pkgs/by-name/we/websocat/package.nix b/pkgs/by-name/we/websocat/package.nix
new file mode 100644
index 000000000000..a0e14ac56c06
--- /dev/null
+++ b/pkgs/by-name/we/websocat/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  stdenv,
+  bash,
+  darwin,
+  fetchFromGitHub,
+  libiconv,
+  makeWrapper,
+  openssl,
+  pkg-config,
+  rustPlatform,
+  versionCheckHook,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "websocat";
+  version = "1.14.0";
+
+  src = fetchFromGitHub {
+    owner = "vi";
+    repo = "websocat";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-v5+9cbKe3c12/SrW7mgN6tvQIiAuweqvMIl46Ce9f2A=";
+  };
+
+  cargoHash = "sha256-2THUFcaM4niB7YiQiRXJQuaQu02fpgZKPWrejfhmRQ0=";
+
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs =
+    [ openssl ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      libiconv
+      darwin.apple_sdk.frameworks.Security
+    ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  buildFeatures = [ "ssl" ];
+
+  # Needed to get openssl-sys to use pkg-config.
+  OPENSSL_NO_VENDOR = 1;
+
+  # The wrapping is required so that the "sh-c" option of websocat works even
+  # if sh is not in the PATH (as can happen, for instance, when websocat is
+  # started as a systemd service).
+  postInstall = ''
+    wrapProgram $out/bin/websocat \
+      --prefix PATH : ${lib.makeBinPath [ bash ]}
+  '';
+
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "Command-line client for WebSockets (like netcat/socat)";
+    homepage = "https://github.com/vi/websocat";
+    changelog = "https://github.com/vi/websocat/releases/tag/v${version}";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      thoughtpolice
+      Br1ght0ne
+    ];
+    mainProgram = "websocat";
+  };
+}
diff --git a/pkgs/tools/misc/websocat/default.nix b/pkgs/tools/misc/websocat/default.nix
deleted file mode 100644
index 89f9acd7bc9f..000000000000
--- a/pkgs/tools/misc/websocat/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{
-  lib,
-  stdenv,
-  bash,
-  fetchFromGitHub,
-  libiconv,
-  makeWrapper,
-  openssl,
-  pkg-config,
-  rustPlatform,
-  Security,
-  versionCheckHook,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "websocat";
-  version = "1.14.0";
-
-  src = fetchFromGitHub {
-    owner = "vi";
-    repo = "websocat";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-v5+9cbKe3c12/SrW7mgN6tvQIiAuweqvMIl46Ce9f2A=";
-  };
-
-  cargoHash = "sha256-2THUFcaM4niB7YiQiRXJQuaQu02fpgZKPWrejfhmRQ0=";
-
-  nativeBuildInputs = [
-    pkg-config
-    makeWrapper
-  ];
-
-  buildInputs =
-    [ openssl ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      libiconv
-      Security
-    ];
-
-  nativeInstallCheckInputs = [ versionCheckHook ];
-
-  buildFeatures = [ "ssl" ];
-
-  # Needed to get openssl-sys to use pkg-config.
-  OPENSSL_NO_VENDOR = 1;
-
-  # The wrapping is required so that the "sh-c" option of websocat works even
-  # if sh is not in the PATH (as can happen, for instance, when websocat is
-  # started as a systemd service).
-  postInstall = ''
-    wrapProgram $out/bin/websocat \
-      --prefix PATH : ${lib.makeBinPath [ bash ]}
-  '';
-
-  doInstallCheck = true;
-
-  meta = with lib; {
-    description = "Command-line client for WebSockets (like netcat/socat)";
-    homepage = "https://github.com/vi/websocat";
-    changelog = "https://github.com/vi/websocat/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      thoughtpolice
-      Br1ght0ne
-    ];
-    mainProgram = "websocat";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6d18c1a3849..de5f8be121c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18176,10 +18176,6 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Security;
   };
 
-  websocat = callPackage ../tools/misc/websocat {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   vector = callPackage ../tools/misc/vector {
     inherit (darwin.apple_sdk.frameworks) Security CoreServices SystemConfiguration;
   };
