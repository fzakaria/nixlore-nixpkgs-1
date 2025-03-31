From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ipmitool: remove 'with lib'
Date: Mon, 31 Mar 2025 17:27:25 +0000
Message-ID: <394962.patch.e45586cbe906@nixpkgs.nixlore.dev>
In-Reply-To: <394962@nixpkgs.nixlore.dev>
References: <394962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394962/commits/e45586cbe906efd1134e6b3606741d636c4d9f40
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/ipmitool/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ip/ipmitool/package.nix b/pkgs/by-name/ip/ipmitool/package.nix
index 866f6b9fd150..92a5e247a42a 100644
--- a/pkgs/by-name/ip/ipmitool/package.nix
+++ b/pkgs/by-name/ip/ipmitool/package.nix
@@ -46,12 +46,12 @@ stdenv.mkDerivation {
 
   configureFlags = [ "--disable-registry-download" ];
 
-  meta = with lib; {
+  meta = {
     description = "Command-line interface to IPMI-enabled devices";
     mainProgram = "ipmitool";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     homepage = "https://github.com/ipmitool/ipmitool";
-    platforms = platforms.unix;
-    maintainers = with maintainers; [ fpletz ];
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ fpletz ];
   };
 }
