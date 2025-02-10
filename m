From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] linux-manual: remove use of with lib;
Date: Mon, 10 Feb 2025 19:29:30 +0000
Message-ID: <380978.patch.0b0485e729ff@nixpkgs.nixlore.dev>
In-Reply-To: <380978@nixpkgs.nixlore.dev>
References: <380978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380978/commits/0b0485e729fffd8421dc1c95d5dc71335fb73f03
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/linux-manual/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index 66d2f25c35f3..bd3b56122682 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -36,10 +36,10 @@ stdenv.mkDerivation {
     test -f $mandir/kmalloc.9
   '';
 
-  meta = with lib; {
+  meta = {
     homepage = "https://kernel.org/";
     description = "Linux kernel API manual pages";
-    license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mvs ];
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mvs ];
   };
 }
