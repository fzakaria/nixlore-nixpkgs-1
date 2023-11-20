From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] nrpl: use new buildNimPackage
Date: Mon, 20 Nov 2023 10:30:21 +0000
Message-ID: <268685.patch.a3d5347e1201@nixpkgs.nixlore.dev>
In-Reply-To: <268685@nixpkgs.nixlore.dev>
References: <268685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268685/commits/a3d5347e12012107947b4f4d4338609250b05bf9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrpl/package.nix        | 39 ++++++++++++++++++++++++
 pkgs/development/tools/nrpl/default.nix | 40 -------------------------
 pkgs/top-level/all-packages.nix         |  2 --
 3 files changed, 39 insertions(+), 42 deletions(-)
 create mode 100644 pkgs/by-name/nr/nrpl/package.nix
 delete mode 100644 pkgs/development/tools/nrpl/default.nix

diff --git a/pkgs/by-name/nr/nrpl/package.nix b/pkgs/by-name/nr/nrpl/package.nix
new file mode 100644
index 000000000000..31ed20246e67
--- /dev/null
+++ b/pkgs/by-name/nr/nrpl/package.nix
@@ -0,0 +1,39 @@
+{ lib, buildNimPackage, fetchFromGitHub, fetchpatch, makeWrapper, nim, pcre, tinycc }:
+
+buildNimPackage {
+  pname = "nrpl";
+  version = "20150522";
+
+  src = fetchFromGitHub {
+    owner  = "wheineman";
+    repo   = "nrpl";
+    rev    = "6d6c189ab7d1c905cc29dc678d66e9e132026f69";
+    sha256 = "1cly9lhrawnc42r31b7r0p0i6hcx8r00aa17gv7w9pcpj8ngb4v2";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ pcre ];
+
+  patches = [
+    (fetchpatch {
+      url    = "https://patch-diff.githubusercontent.com/raw/wheineman/nrpl/pull/12.patch";
+      name   = "update_for_new_nim.patch";
+      sha256 = "1zff7inhn3l1jnxcnidy705lzi3wqib1chf4rayh1g9i23an7wg1";
+    })
+  ];
+
+  NIX_LDFLAGS = "-lpcre";
+
+  postFixup = ''
+    wrapProgram $out/bin/nrpl \
+      --prefix PATH : ${lib.makeBinPath [ nim tinycc ]}
+  '';
+
+  meta = with lib; {
+    description = "REPL for the Nim programming language";
+    homepage = "https://github.com/wheineman/nrpl";
+    license = licenses.mit;
+    maintainers = with maintainers; [ peterhoeg ];
+    platforms = with platforms; linux ++ darwin;
+  };
+}
diff --git a/pkgs/development/tools/nrpl/default.nix b/pkgs/development/tools/nrpl/default.nix
deleted file mode 100644
index 84147faf74e5..000000000000
--- a/pkgs/development/tools/nrpl/default.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{ lib, nimPackages, fetchFromGitHub, fetchpatch, makeWrapper, pcre, tinycc }:
-
-nimPackages.buildNimPackage {
-  pname = "nrpl";
-  version = "20150522";
-  nimBinOnly = true;
-
-  src = fetchFromGitHub {
-    owner  = "wheineman";
-    repo   = "nrpl";
-    rev    = "6d6c189ab7d1c905cc29dc678d66e9e132026f69";
-    sha256 = "1cly9lhrawnc42r31b7r0p0i6hcx8r00aa17gv7w9pcpj8ngb4v2";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ pcre ];
-
-  patches = [
-    (fetchpatch {
-      url    = "https://patch-diff.githubusercontent.com/raw/wheineman/nrpl/pull/12.patch";
-      name   = "update_for_new_nim.patch";
-      sha256 = "1zff7inhn3l1jnxcnidy705lzi3wqib1chf4rayh1g9i23an7wg1";
-    })
-  ];
-
-  NIX_LDFLAGS = "-lpcre";
-
-  postFixup = ''
-    wrapProgram $out/bin/nrpl \
-      --prefix PATH : ${lib.makeBinPath [ nimPackages.nim tinycc ]}
-  '';
-
-  meta = with lib; {
-    description = "REPL for the Nim programming language";
-    homepage = "https://github.com/wheineman/nrpl";
-    license = licenses.mit;
-    maintainers = with maintainers; [ peterhoeg ];
-    platforms = with platforms; linux ++ darwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90c18edfb19e..59e26a217916 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16801,8 +16801,6 @@ with pkgs;
   buildNimPackage = callPackage ../development/compilers/nim/build-nim-package.nix { };
   nimOverrides = callPackage ./nim-overrides.nix { };
 
-  nrpl = callPackage ../development/tools/nrpl { };
-
   nimlsp = callPackage ../development/tools/misc/nimlsp { };
 
   neko = callPackage ../development/compilers/neko { };
