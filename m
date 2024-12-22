From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sd: use new Darwin SDK pattern
Date: Sun, 22 Dec 2024 01:01:26 +0000
Message-ID: <367254.patch.53038c609fd3@nixpkgs.nixlore.dev>
In-Reply-To: <367254@nixpkgs.nixlore.dev>
References: <367254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367254/commits/53038c609fd344e585bb69bf2675477f1f9bc90c
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sd/package.nix  | 40 ++++++++++++++++++++++++++++++
 pkgs/tools/text/sd/default.nix  | 44 ---------------------------------
 pkgs/top-level/all-packages.nix |  4 ---
 3 files changed, 40 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/sd/sd/package.nix
 delete mode 100644 pkgs/tools/text/sd/default.nix

diff --git a/pkgs/by-name/sd/sd/package.nix b/pkgs/by-name/sd/sd/package.nix
new file mode 100644
index 000000000000..5734960eb074
--- /dev/null
+++ b/pkgs/by-name/sd/sd/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  installShellFiles,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sd";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "chmln";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-hC4VKEgrAVuqOX7b24XhtrxrnJW5kmlX4E6QbY9H8OA=";
+  };
+
+  cargoHash = "sha256-IhCuWCaSU7c7Tot4uvxE7oabY69wDLstuBN35OzkQcU=";
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  postInstall = ''
+    installManPage gen/sd.1
+
+    installShellCompletion gen/completions/sd.{bash,fish}
+    installShellCompletion --zsh gen/completions/_sd
+  '';
+
+  meta = {
+    description = "Intuitive find & replace CLI (sed alternative)";
+    mainProgram = "sd";
+    homepage = "https://github.com/chmln/sd";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      amar1729
+      Br1ght0ne
+    ];
+  };
+}
diff --git a/pkgs/tools/text/sd/default.nix b/pkgs/tools/text/sd/default.nix
deleted file mode 100644
index 4469739ce162..000000000000
--- a/pkgs/tools/text/sd/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  rustPlatform,
-  installShellFiles,
-  Security,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "sd";
-  version = "1.0.0";
-
-  src = fetchFromGitHub {
-    owner = "chmln";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-hC4VKEgrAVuqOX7b24XhtrxrnJW5kmlX4E6QbY9H8OA=";
-  };
-
-  cargoHash = "sha256-IhCuWCaSU7c7Tot4uvxE7oabY69wDLstuBN35OzkQcU=";
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ Security ];
-
-  postInstall = ''
-    installManPage gen/sd.1
-
-    installShellCompletion gen/completions/sd.{bash,fish}
-    installShellCompletion --zsh gen/completions/_sd
-  '';
-
-  meta = with lib; {
-    description = "Intuitive find & replace CLI (sed alternative)";
-    mainProgram = "sd";
-    homepage = "https://github.com/chmln/sd";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      amar1729
-      Br1ght0ne
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0de88d9b682..da36bff117a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5124,10 +5124,6 @@ with pkgs;
 
   scfbuild = python3.pkgs.callPackage ../tools/misc/scfbuild { };
 
-  sd = callPackage ../tools/text/sd {
-    inherit (darwin.apple_sdk.frameworks) Security;
-  };
-
   securefs = darwin.apple_sdk_11_0.callPackage ../tools/filesystems/securefs { };
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
