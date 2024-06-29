From: "wuyoli" <wuyoli@tilde.team>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] idris2Pkgs.idris2-rational: init at 2024-06-29
Date: Sat, 29 Jun 2024 20:18:17 +0000
Message-ID: <323443.patch.c6bd0d0c6679@nixpkgs.nixlore.dev>
In-Reply-To: <323443@nixpkgs.nixlore.dev>
References: <323443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323443/commits/c6bd0d0c6679db12027c1a9600facccc8b64f998
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/idris2/default.nix  |  1 +
 pkgs/development/compilers/idris2/rational.nix | 16 ++++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/compilers/idris2/rational.nix

diff --git a/pkgs/development/compilers/idris2/default.nix b/pkgs/development/compilers/idris2/default.nix
index 79a90cbee0f3..11585fd7f6b0 100644
--- a/pkgs/development/compilers/idris2/default.nix
+++ b/pkgs/development/compilers/idris2/default.nix
@@ -6,6 +6,7 @@ let
 in {
   idris2 = callPackage ./idris2.nix { };
   idris2Lsp = callPackage ./idris2-lsp.nix { };
+  idris2-rational = callPackage ./rational.nix { };
 
   buildIdris = callPackage ./build-idris.nix { };
 
diff --git a/pkgs/development/compilers/idris2/rational.nix b/pkgs/development/compilers/idris2/rational.nix
new file mode 100644
index 000000000000..c6ea805a0429
--- /dev/null
+++ b/pkgs/development/compilers/idris2/rational.nix
@@ -0,0 +1,16 @@
+{ fetchFromGitea, idris2Packages }:
+
+# Assuming the previous example lives in `lsp-lib.nix`:
+let rationalPkg = idris2Packages.buildIdris {
+      ipkgName = "idris2-rational";
+      version = "2024-06-29";
+      src = fetchFromGitea {
+         domain = "git.envs.net";
+         owner = "iacore";
+         repo = "idris2-rational";
+         rev = "main";
+         hash = "sha256-0000000000000000000000000000000000000000000=";
+      };
+      idrisLibraries = [ ];
+    };
+in rationalPkg.library
