From: "Alexis Hildebrandt" <afh@surryhill.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] texinfo: 7.0.3 -> 7.1
Date: Fri, 20 Oct 2023 11:36:48 +0000
Message-ID: <262276.patch.d60f2c9bcb0a@nixpkgs.nixlore.dev>
In-Reply-To: <262276@nixpkgs.nixlore.dev>
References: <262276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262276/commits/d60f2c9bcb0aaad86307af93e1e2cb4c350f107b
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: http://git.savannah.gnu.org/cgit/texinfo.git/diff/?id=texinfo-7.0.3&id2=texinfo-7.1

Changelog: http://git.savannah.gnu.org/cgit/texinfo.git/tree/ChangeLog?h=texinfo-7.1

Co-authored-by: Anderson Torres <torres.anderson.85@protonmail.com>
---
 pkgs/development/tools/misc/texinfo/7.1.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 5 +++--
 2 files changed, 7 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/tools/misc/texinfo/7.1.nix

diff --git a/pkgs/development/tools/misc/texinfo/7.1.nix b/pkgs/development/tools/misc/texinfo/7.1.nix
new file mode 100644
index 000000000000..dff284eca89b
--- /dev/null
+++ b/pkgs/development/tools/misc/texinfo/7.1.nix
@@ -0,0 +1,4 @@
+import ./common.nix {
+  version = "7.1";
+  sha256 = "sha256-3u7J8Z8VngRv34rSIjGYGAbawzLMNy8cdjUErYKzCVM=";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2a4e2631e922..ff3f410bcbc3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19685,8 +19685,9 @@ with pkgs;
   texinfo6_5 = callPackage ../development/tools/misc/texinfo/6.5.nix { }; # needed for allegro
   texinfo6_7 = callPackage ../development/tools/misc/texinfo/6.7.nix { }; # needed for gpm, iksemel and fwknop
   texinfo6 = callPackage ../development/tools/misc/texinfo/6.8.nix { };
-  texinfo7 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
-  texinfo = texinfo7;
+  texinfo7_0 = callPackage ../development/tools/misc/texinfo/7.0.nix { };
+  texinfo7_1 = callPackage ../development/tools/misc/texinfo/7.1.nix { };
+  texinfo = texinfo7_1;
   texinfoInteractive = texinfo.override { interactive = true; };
 
   texi2html = callPackage ../development/tools/misc/texi2html { };
