From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitprompt-rs: move to by-name
Date: Tue, 14 May 2024 18:29:51 +0000
Message-ID: <311714.patch.cd833bc84ed5@nixpkgs.nixlore.dev>
In-Reply-To: <311714@nixpkgs.nixlore.dev>
References: <311714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311714/commits/cd833bc84ed588a8a85345c02295e79106d80be7
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gitprompt-rs/default.nix                  | 32 ----------------
 pkgs/by-name/gi/gitprompt-rs/package.nix      | 38 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 38 insertions(+), 34 deletions(-)
 delete mode 100644 pkgs/applications/version-management/gitprompt-rs/default.nix
 create mode 100644 pkgs/by-name/gi/gitprompt-rs/package.nix

diff --git a/pkgs/applications/version-management/gitprompt-rs/default.nix b/pkgs/applications/version-management/gitprompt-rs/default.nix
deleted file mode 100644
index 4df54080513c..000000000000
--- a/pkgs/applications/version-management/gitprompt-rs/default.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  git,
-}:
-rustPlatform.buildRustPackage rec {
-  pname = "gitprompt-rs";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "9ary";
-    repo = pname;
-    rev = version;
-    hash = "sha256-BqI3LbG7I/0wjzJaP8bxRwTM56joLqVaQCmAydX5vQM=";
-  };
-
-  cargoHash = "sha256-KBBdhiXEZz1/w6Zr/LogyceBdCn1ebfkVgGbtcdAeis=";
-
-  postPatch = ''
-    substituteInPlace src/main.rs \
-      --replace 'Command::new("git")' 'Command::new("${git}/bin/git")'
-  '';
-
-  meta = with lib; {
-    description = "Simple Git prompt";
-    homepage = "https://github.com/9ary/gitprompt-rs";
-    license = with licenses; [ mpl20 ];
-    maintainers = with maintainers; [ isabelroses cafkafk ];
-    mainProgram = "gitprompt-rs";
-  };
-}
diff --git a/pkgs/by-name/gi/gitprompt-rs/package.nix b/pkgs/by-name/gi/gitprompt-rs/package.nix
new file mode 100644
index 000000000000..b7b1987ae53a
--- /dev/null
+++ b/pkgs/by-name/gi/gitprompt-rs/package.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  git,
+}:
+let
+  version = "0.3.0";
+in
+rustPlatform.buildRustPackage {
+  pname = "gitprompt-rs";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "9ary";
+    repo = "gitprompt-rs";
+    rev = version;
+    hash = "sha256-BqI3LbG7I/0wjzJaP8bxRwTM56joLqVaQCmAydX5vQM=";
+  };
+
+  cargoHash = "sha256-KBBdhiXEZz1/w6Zr/LogyceBdCn1ebfkVgGbtcdAeis=";
+
+  postPatch = ''
+    substituteInPlace src/main.rs \
+      --replace 'Command::new("git")' 'Command::new("${git}/bin/git")'
+  '';
+
+  meta = {
+    description = "Simple Git prompt";
+    homepage = "https://github.com/9ary/gitprompt-rs";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [
+      isabelroses
+      cafkafk
+    ];
+    mainProgram = "gitprompt-rs";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 70c7e48a82bb..6e13d6e4f72d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2495,8 +2495,6 @@ with pkgs;
 
   gitnr = callPackage ../applications/version-management/gitnr { };
 
-  gitprompt-rs = callPackage ../applications/version-management/gitprompt-rs/default.nix { };
-
   gitsign = callPackage ../applications/version-management/gitsign { };
 
   gitstats = callPackage ../applications/version-management/gitstats { };
