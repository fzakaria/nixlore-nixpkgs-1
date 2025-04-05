From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] casync: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:15 +0000
Message-ID: <396168.patch.fa22172b29d5@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/fa22172b29d5e747d02571af83cb39700491a456
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/casync/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/casync/default.nix b/pkgs/applications/networking/sync/casync/default.nix
index 3e8fa37f5d4b..7a5d498b4bac 100644
--- a/pkgs/applications/networking/sync/casync/default.nix
+++ b/pkgs/applications/networking/sync/casync/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   stdenv,
   fetchFromGitHub,
   meson,
@@ -15,7 +16,7 @@
   xz,
   zstd,
   fuseSupport ? true,
-  selinuxSupport ? true,
+  selinuxSupport ? config.selinuxSupport,
   udevSupport ? true,
   glibcLocales,
   rsync,
