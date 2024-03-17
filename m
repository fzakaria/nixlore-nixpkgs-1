From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 65/72] Undo the libuuid diff, it's not needed for right now.
Date: Sun, 17 Mar 2024 07:49:02 +0000
Message-ID: <296581.patch.3cba71ff8a9f@nixpkgs.nixlore.dev>
In-Reply-To: <296581@nixpkgs.nixlore.dev>
References: <296581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296581/commits/3cba71ff8a9f17dca6052ef2035490e3b2d38aec
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8f4bebb8d7d0..ad943b45ca57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27041,8 +27041,8 @@ with pkgs;
 
   libossp_uuid = callPackage ../development/libraries/libossp-uuid { };
 
-  libuuid = if stdenv.isLinux then util-linuxMinimal
-    else if stdenv.isFreeBSD then e2fsprogs
+  libuuid = if stdenv.isLinux
+    then util-linuxMinimal
     else null;
 
   light = callPackage ../os-specific/linux/light { };
