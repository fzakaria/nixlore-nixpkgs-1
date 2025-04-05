From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] postgresql: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:14 +0000
Message-ID: <396168.patch.e10bac424ab9@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/e10bac424ab90522cdd08a1a9946157c7d01624e
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/postgresql/generic.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index e07b6c2616a3..a8a9cbb4b08a 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -3,6 +3,7 @@ let
   generic =
     # utils
     {
+      config,
       stdenv,
       fetchFromGitHub,
       fetchpatch,
@@ -98,7 +99,7 @@ let
       tcl,
 
       # SELinux
-      selinuxSupport ? false,
+      selinuxSupport ? config.selinuxSupport,
       libselinux,
 
       # Systemd
