From: "Anomalocaridid" <29845794+Anomalocaridid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] handlr-regex: migrate to pkgs/by-name
Date: Mon, 04 Dec 2023 01:39:01 +0000
Message-ID: <271957.patch.db4ce465edd2@nixpkgs.nixlore.dev>
In-Reply-To: <271957@nixpkgs.nixlore.dev>
References: <271957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271957/commits/db4ce465edd23222973fff494b0cc3a522d7a3dc
X-GitHub-Login: Anomalocaridid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/handlr-regex/package.nix | 39 ++++++++++++++++++++++++
 pkgs/tools/misc/handlr-regex/default.nix | 39 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 39 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/by-name/ha/handlr-regex/package.nix
 delete mode 100644 pkgs/tools/misc/handlr-regex/default.nix

diff --git a/pkgs/by-name/ha/handlr-regex/package.nix b/pkgs/by-name/ha/handlr-regex/package.nix
new file mode 100644
index 000000000000..7b6b886524cf
--- /dev/null
+++ b/pkgs/by-name/ha/handlr-regex/package.nix
@@ -0,0 +1,39 @@
+{ lib, rustPlatform, fetchFromGitHub, shared-mime-info, libiconv, installShellFiles }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "handlr-regex";
+  version = "0.8.5";
+
+  src = fetchFromGitHub {
+    owner = "Anomalocaridid";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "sha256-X0j62Ntu/ouBVm09iKxU3pps8mbL5V5gA65Maa4b0AY=";
+  };
+
+  cargoSha256 = "sha256-byR7CM876z5tAXmbcUfI0CnJrc/D6CxfjBJhuJMSFmg=";
+
+  nativeBuildInputs = [ installShellFiles shared-mime-info ];
+  buildInputs = [ libiconv ];
+
+  preCheck = ''
+    export HOME=$TEMPDIR
+  '';
+
+  postInstall = ''
+    installShellCompletion \
+      --zsh assets/completions/_handlr \
+      --bash assets/completions/handlr \
+      --fish assets/completions/handlr.fish
+
+    installManPage assets/manual/man1/*
+  '';
+
+  meta = with lib; {
+    description = "Fork of handlr with support for regex";
+    homepage = "https://github.com/Anomalocaridid/handlr-regex";
+    license = licenses.mit;
+    maintainers = with maintainers; [ anomalocaris ];
+    mainProgram = "handlr";
+  };
+}
diff --git a/pkgs/tools/misc/handlr-regex/default.nix b/pkgs/tools/misc/handlr-regex/default.nix
deleted file mode 100644
index 7b6b886524cf..000000000000
--- a/pkgs/tools/misc/handlr-regex/default.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub, shared-mime-info, libiconv, installShellFiles }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "handlr-regex";
-  version = "0.8.5";
-
-  src = fetchFromGitHub {
-    owner = "Anomalocaridid";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "sha256-X0j62Ntu/ouBVm09iKxU3pps8mbL5V5gA65Maa4b0AY=";
-  };
-
-  cargoSha256 = "sha256-byR7CM876z5tAXmbcUfI0CnJrc/D6CxfjBJhuJMSFmg=";
-
-  nativeBuildInputs = [ installShellFiles shared-mime-info ];
-  buildInputs = [ libiconv ];
-
-  preCheck = ''
-    export HOME=$TEMPDIR
-  '';
-
-  postInstall = ''
-    installShellCompletion \
-      --zsh assets/completions/_handlr \
-      --bash assets/completions/handlr \
-      --fish assets/completions/handlr.fish
-
-    installManPage assets/manual/man1/*
-  '';
-
-  meta = with lib; {
-    description = "Fork of handlr with support for regex";
-    homepage = "https://github.com/Anomalocaridid/handlr-regex";
-    license = licenses.mit;
-    maintainers = with maintainers; [ anomalocaris ];
-    mainProgram = "handlr";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29fef33a90b0..d96f8df30879 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33515,8 +33515,6 @@ with pkgs;
 
   handlr = callPackage ../tools/misc/handlr { };
 
-  handlr-regex = callPackage ../tools/misc/handlr-regex { };
-
   jftui = callPackage ../applications/video/jftui { };
 
   lime = callPackage ../development/libraries/lime { };
