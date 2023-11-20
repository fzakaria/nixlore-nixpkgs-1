From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/26] nimble: migrate from nimPackages
Date: Mon, 20 Nov 2023 10:30:25 +0000
Message-ID: <268685.patch.c71cb1e35679@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/c71cb1e35679cc4538e2be0e7775d684d619e27e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix            | 31 +++++++++++++++++++
 .../nim-packages/nimble/default.nix           | 30 ------------------
 pkgs/top-level/nim-packages.nix               |  2 --
 3 files changed, 31 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/ni/nimble/package.nix
 delete mode 100644 pkgs/development/nim-packages/nimble/default.nix

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
new file mode 100644
index 000000000000..4e7457a88182
--- /dev/null
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -0,0 +1,31 @@
+{ lib, buildNimPackage, fetchFromGitHub, nim, makeWrapper }:
+
+buildNimPackage (final: prev: {
+  pname = "nimble";
+  version = "0.14.2";
+
+  requiredNimVersion = 1;
+
+  src = fetchFromGitHub {
+    owner = "nim-lang";
+    repo = "nimble";
+    rev = "v${final.version}";
+    hash = "sha256-8b5yKvEl7c7wA/8cpdaN2CSvawQJzuRce6mULj3z/mI=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  doCheck = false; # it works on their machine
+
+  postInstall = ''
+    wrapProgram $out/bin/nimble \
+      --suffix PATH : ${lib.makeBinPath [ nim ]}
+  '';
+
+  meta = {
+    description = "Package manager for the Nim programming language";
+    homepage = "https://github.com/nim-lang/nimble";
+    license = lib.licenses.bsd3;
+    mainProgram = "nimble";
+  };
+})
diff --git a/pkgs/development/nim-packages/nimble/default.nix b/pkgs/development/nim-packages/nimble/default.nix
deleted file mode 100644
index d89810bb94d4..000000000000
--- a/pkgs/development/nim-packages/nimble/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, buildNimPackage, fetchFromGitHub, nim, makeWrapper }:
-
-buildNimPackage (final: prev: {
-  pname = "nimble";
-  version = "0.14.2";
-
-  src = fetchFromGitHub {
-    owner = "nim-lang";
-    repo = "nimble";
-    rev = "v${final.version}";
-    hash = "sha256-8b5yKvEl7c7wA/8cpdaN2CSvawQJzuRce6mULj3z/mI=";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  doCheck = false; # it works on their machine
-
-  postInstall = ''
-    wrapProgram $out/bin/nimble \
-      --suffix PATH : ${lib.makeBinPath [ nim ]}
-  '';
-
-  meta = with lib; {
-    description = "Package manager for the Nim programming language";
-    homepage = "https://github.com/nim-lang/nimble";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ ehmry ];
-    mainProgram = "nimble";
-  };
-})
diff --git a/pkgs/top-level/nim-packages.nix b/pkgs/top-level/nim-packages.nix
index e815f876fdbd..7efc57db3410 100644
--- a/pkgs/top-level/nim-packages.nix
+++ b/pkgs/top-level/nim-packages.nix
@@ -52,8 +52,6 @@ lib.makeScope newScope (self:
 
     markdown = callPackage ../development/nim-packages/markdown { };
 
-    nimble = callPackage ../development/nim-packages/nimble { };
-
     nimcrypto = callPackage ../development/nim-packages/nimcrypto { };
 
     nimbox = callPackage ../development/nim-packages/nimbox { };
