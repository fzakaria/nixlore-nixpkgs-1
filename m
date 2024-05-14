From: "booniepepper" <justin@so.dang.cool>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sigi: 3.6.3 -> 3.6.4
Date: Tue, 14 May 2024 16:18:44 +0000
Message-ID: <311687.patch.93f6f278c5a4@nixpkgs.nixlore.dev>
In-Reply-To: <311687@nixpkgs.nixlore.dev>
References: <311687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311687/commits/93f6f278c5a4be0ed37b1414e373d513e2768f3d
X-GitHub-Login: booniepepper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/sigi/default.nix | 31 -------------------------
 pkgs/by-name/si/sigi/package.nix        | 31 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/applications/misc/sigi/default.nix
 create mode 100644 pkgs/by-name/si/sigi/package.nix

diff --git a/pkgs/applications/misc/sigi/default.nix b/pkgs/applications/misc/sigi/default.nix
deleted file mode 100644
index 16df94f4d0f9..000000000000
--- a/pkgs/applications/misc/sigi/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ lib, rustPlatform, fetchCrate, installShellFiles, testers, sigi }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "sigi";
-  version = "3.6.3";
-
-  src = fetchCrate {
-    inherit pname version;
-    hash = "sha256-JGQ9UbkS3Q1ohy6vtiUlPijuffH4Gb99cZCKreGqE/U=";
-  };
-
-  cargoHash = "sha256-W/ekk4tsYxG7FXzJW5i0Ii7nLgDHCSCjO3couN+/sMk=";
-  nativeBuildInputs = [ installShellFiles ];
-
-  # In case anything goes wrong.
-  checkFlags = [ "RUST_BACKTRACE=1" ];
-
-  postInstall = ''
-    installManPage sigi.1
-  '';
-
-  passthru.tests.version = testers.testVersion { package = sigi; };
-
-  meta = with lib; {
-    description = "Organizing CLI for people who don't love organizing.";
-    homepage = "https://github.com/sigi-cli/sigi";
-    license = licenses.gpl2;
-    maintainers = with maintainers; [ booniepepper ];
-    mainProgram = "sigi";
-  };
-}
diff --git a/pkgs/by-name/si/sigi/package.nix b/pkgs/by-name/si/sigi/package.nix
new file mode 100644
index 000000000000..2c23d52a40df
--- /dev/null
+++ b/pkgs/by-name/si/sigi/package.nix
@@ -0,0 +1,31 @@
+{ lib, rustPlatform, fetchCrate, installShellFiles, testers, sigi }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "sigi";
+  version = "3.6.4";
+
+  src = fetchCrate {
+    inherit pname version;
+    hash = "sha256-hw4dLQlIftbQfUK9+MT29jPPaeOPVLfkR6nqxJkn+t0=";
+  };
+
+  cargoHash = "sha256-WS+75LeXBuw6P1PZpygVrWbEHOuQCCzM9hsmkLwHsIg=";
+  nativeBuildInputs = [ installShellFiles ];
+
+  # In case anything goes wrong.
+  checkFlags = [ "RUST_BACKTRACE=1" ];
+
+  postInstall = ''
+    installManPage sigi.1
+  '';
+
+  passthru.tests.version = testers.testVersion { package = sigi; };
+
+  meta = with lib; {
+    description = "Organizing CLI for people who don't love organizing.";
+    homepage = "https://github.com/sigi-cli/sigi";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ booniepepper ];
+    mainProgram = "sigi";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7e48a82bb..4485edb5c719 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12925,8 +12925,6 @@ with pkgs;
 
   sigal = callPackage ../applications/misc/sigal { };
 
-  sigi = callPackage ../applications/misc/sigi { };
-
   sigil = libsForQt5.callPackage ../applications/editors/sigil { };
 
   signalbackup-tools = darwin.apple_sdk_11_0.callPackage
