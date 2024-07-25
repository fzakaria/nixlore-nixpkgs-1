From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/35] verifpal: move to by-name
Date: Thu, 25 Jul 2024 20:39:49 +0000
Message-ID: <329997.patch.159042ff69e6@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/159042ff69e64df4c0e99581e2ff82332d469537
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/verifpal/package.nix     | 36 ++++++++++++++++++++++++
 pkgs/tools/security/verifpal/default.nix | 36 ------------------------
 pkgs/top-level/all-packages.nix          |  2 --
 3 files changed, 36 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ve/verifpal/package.nix
 delete mode 100644 pkgs/tools/security/verifpal/default.nix

diff --git a/pkgs/by-name/ve/verifpal/package.nix b/pkgs/by-name/ve/verifpal/package.nix
new file mode 100644
index 000000000000..378bd4731a41
--- /dev/null
+++ b/pkgs/by-name/ve/verifpal/package.nix
@@ -0,0 +1,36 @@
+{ lib
+, fetchgit
+, buildGoModule
+, pigeon
+}:
+
+buildGoModule rec {
+  pname = "verifpal";
+  version = "0.27.0";
+
+  src = fetchgit {
+    url = "https://source.symbolic.software/verifpal/verifpal.git";
+    rev = "v${version}";
+    hash = "sha256-rihY5p6nJ1PKjI+gn3NNXy+uzeBG2UNyRYy3UjScf2Q=";
+  };
+
+  vendorHash = "sha256-XOCRwh2nEIC+GjGwqd7nhGWQD7vBMLEZZ2FNxs0NX+E=";
+
+  nativeBuildInputs = [ pigeon ];
+
+  subPackages = [ "cmd/verifpal" ];
+
+  # goversioninfo is for Windows only and can be skipped during go generate
+  preBuild = ''
+    substituteInPlace cmd/verifpal/main.go --replace "go:generate goversioninfo" "(disabled goversioninfo)"
+    go generate verifpal.com/cmd/verifpal
+  '';
+
+  meta = {
+    homepage = "https://verifpal.com/";
+    description = "Cryptographic protocol analysis for students and engineers";
+    mainProgram = "verifpal";
+    maintainers = with lib.maintainers; [ zimbatm ];
+    license = with lib.licenses; [ gpl3 ];
+  };
+}
diff --git a/pkgs/tools/security/verifpal/default.nix b/pkgs/tools/security/verifpal/default.nix
deleted file mode 100644
index 378bd4731a41..000000000000
--- a/pkgs/tools/security/verifpal/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{ lib
-, fetchgit
-, buildGoModule
-, pigeon
-}:
-
-buildGoModule rec {
-  pname = "verifpal";
-  version = "0.27.0";
-
-  src = fetchgit {
-    url = "https://source.symbolic.software/verifpal/verifpal.git";
-    rev = "v${version}";
-    hash = "sha256-rihY5p6nJ1PKjI+gn3NNXy+uzeBG2UNyRYy3UjScf2Q=";
-  };
-
-  vendorHash = "sha256-XOCRwh2nEIC+GjGwqd7nhGWQD7vBMLEZZ2FNxs0NX+E=";
-
-  nativeBuildInputs = [ pigeon ];
-
-  subPackages = [ "cmd/verifpal" ];
-
-  # goversioninfo is for Windows only and can be skipped during go generate
-  preBuild = ''
-    substituteInPlace cmd/verifpal/main.go --replace "go:generate goversioninfo" "(disabled goversioninfo)"
-    go generate verifpal.com/cmd/verifpal
-  '';
-
-  meta = {
-    homepage = "https://verifpal.com/";
-    description = "Cryptographic protocol analysis for students and engineers";
-    mainProgram = "verifpal";
-    maintainers = with lib.maintainers; [ zimbatm ];
-    license = with lib.licenses; [ gpl3 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c14f6c1d706f..a668a42d1277 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40126,8 +40126,6 @@ with pkgs;
 
   pigeon = callPackage ../development/tools/pigeon { };
 
-  verifpal = callPackage ../tools/security/verifpal { };
-
   weasis = callPackage ../by-name/we/weasis/package.nix {
     jre = jdk21;
   };
