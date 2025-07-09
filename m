From: "polyfloyd" <floyd@polyfloyd.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] revbank: init at 11.0.0
Date: Wed, 09 Jul 2025 11:53:55 +0000
Message-ID: <423758.patch.4f6a461dc2ed@nixpkgs.nixlore.dev>
In-Reply-To: <423758@nixpkgs.nixlore.dev>
References: <423758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423758/commits/4f6a461dc2ed1f8dfb61346c146a9f03b27713b5
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix  |  2 ++
 pkgs/top-level/perl-packages.nix | 33 ++++++++++++++++++++++++++++++++
 2 files changed, 35 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8281b6bd355f..abb01edd28e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14585,6 +14585,8 @@ with pkgs;
 
   resp-app = libsForQt5.callPackage ../applications/misc/resp-app { };
 
+  revbank = perlPackages.RevBank;
+
   pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
   philipstv = with python3Packages; toPythonApplication philipstv;
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 4c712e9d854e..52480db2e4f1 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -19,6 +19,7 @@
   fetchDebianPatch,
   fetchFromGitHub,
   fetchFromGitLab,
+  fetchFromGitea,
   perl,
   shortenPerlShebang,
   nixosTests,
@@ -30082,6 +30083,38 @@ with self;
     };
   };
 
+  RevBank = buildPerlPackage rec {
+    pname = "RevBank";
+    version = "11.0.0";
+    src = fetchFromGitea {
+      domain = "codeberg.org";
+      owner = "revspace";
+      repo = "revbank";
+      rev = "v${version}";
+      hash = "sha256-bmExgSLsOYJGfw6Ywp8d0PAU6oJZ0gotu0Rioycjhbc=";
+    };
+    propagatedBuildInputs = [
+      CursesUI
+      JSON
+      LWP
+      TermReadLineGnu
+    ];
+    nativeBuildInputs = [ shortenPerlShebang ];
+    postInstall = ''
+      shortenPerlShebang $out/bin/revbank
+      cp -r plugins $out/bin/plugins
+      cp -r data $out/bin/data
+    '';
+    meta = {
+      description = "Prepaid bar tab payment system for hackerspaces";
+      license = with lib.licenses; [
+        artistic1
+        gpl1Plus
+      ];
+      maintainers = with maintainers; [ polyfloyd ];
+    };
+  };
+
   RoleBasic = buildPerlModule {
     pname = "Role-Basic";
     version = "0.13";
