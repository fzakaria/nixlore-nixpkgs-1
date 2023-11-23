From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/26] pkgs/top-level/all-packages.nix: remove self-referential top-level attributes
Date: Thu, 23 Nov 2023 09:35:50 +0000
Message-ID: <269403.patch.2ce630516f55@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403/commits/2ce630516f5533c46f9896359f209305fae58b94
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix  | 9 ++++++---
 pkgs/top-level/perl-packages.nix | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2cea37b8256..17651769c4b6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17885,8 +17885,8 @@ with pkgs;
   python27Packages = python27.pkgs;
   python38Packages = python38.pkgs;
   python39Packages = python39.pkgs;
-  python310Packages = recurseIntoAttrs python310.pkgs;
-  python311Packages = recurseIntoAttrs python311.pkgs;
+  python310Packages = builtins.removeAttrs (recurseIntoAttrs python310.pkgs) [ "pythonPackages" ];
+  python311Packages = builtins.removeAttrs (recurseIntoAttrs python311.pkgs) [ "pythonPackages" ];
   python312Packages = python312.pkgs;
   python313Packages = python313.pkgs;
   pypyPackages = pypy.pkgs;
@@ -34709,7 +34709,10 @@ with pkgs;
 
   picosnitch = callPackage ../tools/networking/picosnitch { };
 
-  pidginPackages = recurseIntoAttrs (callPackage ../applications/networking/instant-messengers/pidgin/pidgin-plugins { });
+  pidginPackages =
+    builtins.removeAttrs
+      (recurseIntoAttrs (callPackage ../applications/networking/instant-messengers/pidgin/pidgin-plugins { }))
+      ["pidginPackages"];
 
   inherit (pidginPackages) pidgin;
 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 91135d86429a..5b5bb1317e99 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -23,7 +23,7 @@ in
 with self; {
 
   inherit perl;
-  perlPackages = self;
+  perlPackages = builtins.removeAttrs self ["perlPackages"];
 
   # Check whether a derivation provides a perl module.
   hasPerlModule = drv: drv ? perlModule ;
