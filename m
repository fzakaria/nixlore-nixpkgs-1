From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] casync: 2-226-gbd8898e -> 2-unstable-2023-10-16
Date: Sun, 11 May 2025 13:49:41 +0000
Message-ID: <406180.patch.4489ace41ad4@nixpkgs.nixlore.dev>
In-Reply-To: <406180@nixpkgs.nixlore.dev>
References: <406180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406180/commits/4489ace41ad40caa3b87a5719b219267aef147da
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/casync/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
index 3e8fa37f5d4b..703af1ab01c7 100644
--- a/pkgs/by-name/ca/casync/package.nix
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation {
   pname = "casync";
-  version = "2-226-gbd8898e";
+  version = "2-unstable-2023-10-16";
 
   src = fetchFromGitHub {
     owner = "systemd";
     repo = "casync";
-    rev = "bd8898ed92685e12022dd33a04c87786b5262344";
-    sha256 = "04ibglizjzyd7ih13q6m7ic78n0mzw9nfmb3zd1fcm9j62qlq11i";
+    rev = "e6817a79d89b48e1c6083fb1868a28f1afb32505";
+    hash = "sha256-L7I80kSG4/ES2tGvHHgvOxJZzF76yeqy2WquKCPhnFk=";
   };
 
   buildInputs =
@@ -39,9 +39,9 @@ stdenv.mkDerivation {
       xz
       zstd
     ]
-    ++ lib.optionals (fuseSupport) [ fuse ]
-    ++ lib.optionals (selinuxSupport) [ libselinux ]
-    ++ lib.optionals (udevSupport) [ udev ];
+    ++ lib.optionals fuseSupport [ fuse ]
+    ++ lib.optionals selinuxSupport [ libselinux ]
+    ++ lib.optionals udevSupport [ udev ];
   nativeBuildInputs = [
     meson
     ninja
