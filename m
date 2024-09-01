From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: Get python from buildPackages for cross compilation
Date: Sun, 01 Sep 2024 18:04:35 +0000
Message-ID: <338865.patch.54d1fbf974dd@nixpkgs.nixlore.dev>
In-Reply-To: <338865@nixpkgs.nixlore.dev>
References: <338865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338865/commits/54d1fbf974dded3a6a086ef7b3fc35d03e22e47a
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/mongodb.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 47d788b753e3..f8edbaf69044 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -13,7 +13,6 @@
 , openldap
 , openssl
 , libpcap
-, python311Packages
 , curl
 , Security
 , CoreFoundation
@@ -32,7 +31,7 @@
 }:
 
 let
-  scons = buildPackages.scons.override{ python3Packages = python311Packages; };
+  scons = buildPackages.scons.override { python3Packages = buildPackages.python311Packages; };
   python = scons.python.withPackages (ps: with ps; [
     pyyaml
     cheetah3
