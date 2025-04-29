From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] noti: migrate to by-name
Date: Tue, 29 Apr 2025 01:06:57 +0000
Message-ID: <402696.patch.21e58324a67c@nixpkgs.nixlore.dev>
In-Reply-To: <402696@nixpkgs.nixlore.dev>
References: <402696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402696/commits/21e58324a67c14303d35e69ad04f502685b5c2dd
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noti/package.nix | 50 +++++++++++++++++++++++++++++
 pkgs/tools/misc/noti/default.nix | 54 --------------------------------
 pkgs/top-level/all-packages.nix  |  4 ---
 3 files changed, 50 insertions(+), 58 deletions(-)
 create mode 100644 pkgs/by-name/no/noti/package.nix
 delete mode 100644 pkgs/tools/misc/noti/default.nix

diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
new file mode 100644
index 000000000000..0c983c9a7450
--- /dev/null
+++ b/pkgs/by-name/no/noti/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+}:
+
+buildGoModule rec {
+  pname = "noti";
+  version = "3.7.0";
+
+  src = fetchFromGitHub {
+    owner = "variadico";
+    repo = "noti";
+    rev = version;
+    hash = "sha256-8CHSbKOiWNYqKBU1kqQm5t02DJq0JfoIaPsU6Ylc46E=";
+  };
+
+  vendorHash = null;
+
+  nativeBuildInputs = [ installShellFiles ];
+
+  ldflags = [
+    "-s"
+    "-w"
+    "-X github.com/variadico/noti/internal/command.Version=${version}"
+  ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  postInstall = ''
+    installManPage docs/man/dist/*
+  '';
+
+  meta = with lib; {
+    description = "Monitor a process and trigger a notification";
+    longDescription = ''
+      Monitor a process and trigger a notification.
+
+      Never sit and wait for some long-running process to finish. Noti can alert
+      you when it's done. You can receive messages on your computer or phone.
+    '';
+    homepage = "https://github.com/variadico/noti";
+    license = licenses.mit;
+    maintainers = with maintainers; [ stites ];
+    mainProgram = "noti";
+  };
+}
diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
deleted file mode 100644
index 71fb707312c9..000000000000
--- a/pkgs/tools/misc/noti/default.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  stdenv,
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  Cocoa,
-  installShellFiles,
-}:
-
-buildGoModule rec {
-  pname = "noti";
-  version = "3.7.0";
-
-  src = fetchFromGitHub {
-    owner = "variadico";
-    repo = "noti";
-    rev = version;
-    hash = "sha256-8CHSbKOiWNYqKBU1kqQm5t02DJq0JfoIaPsU6Ylc46E=";
-  };
-
-  vendorHash = null;
-
-  nativeBuildInputs = [ installShellFiles ];
-
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-
-  ldflags = [
-    "-s"
-    "-w"
-    "-X github.com/variadico/noti/internal/command.Version=${version}"
-  ];
-
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
-
-  postInstall = ''
-    installManPage docs/man/dist/*
-  '';
-
-  meta = with lib; {
-    description = "Monitor a process and trigger a notification";
-    longDescription = ''
-      Monitor a process and trigger a notification.
-
-      Never sit and wait for some long-running process to finish. Noti can alert
-      you when it's done. You can receive messages on your computer or phone.
-    '';
-    homepage = "https://github.com/variadico/noti";
-    license = licenses.mit;
-    maintainers = with maintainers; [ stites ];
-    mainProgram = "noti";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf9e45fe56b7..e1ab19c26110 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2590,10 +2590,6 @@ with pkgs;
 
   nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
 
-  noti = callPackage ../tools/misc/noti {
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-  };
-
   nsz = with python3.pkgs; toPythonApplication nsz;
 
   ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
