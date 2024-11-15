From: "mmkaram" <mahdykaram@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix suggested changes
Date: Fri, 15 Nov 2024 07:45:08 +0000
Message-ID: <356092.patch.d392db8766a0@nixpkgs.nixlore.dev>
In-Reply-To: <356092@nixpkgs.nixlore.dev>
References: <356092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356092/commits/d392db8766a0c438740709ca01fb6bacf18f085c
X-GitHub-Login: mmkaram
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/railsy/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ra/railsy/default.nix b/pkgs/by-name/ra/railsy/default.nix
index a638be7220f3..61bf05610560 100644
--- a/pkgs/by-name/ra/railsy/default.nix
+++ b/pkgs/by-name/ra/railsy/default.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage rec {
   src = fetchFromGitHub {
     owner = "mmkaram";
     repo = "railsy";
-    rev = "v${version}";
+    rev = "ref/tags/v${version}";
     hash = "sha256-rmU5/j2HpErcv+bSeskBSPb/CXXmPPf7cJq9+zAfnc0=";
   };
 
@@ -31,11 +31,11 @@ rustPlatform.buildRustPackage rec {
 
   PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
 
-  meta = with lib; {
+  meta =  {
     description = "Temporary email client in Rust";
     homepage = "https://mmkaram.github.io/railsy.html";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mmkaram ];
-    platforms = platforms.unix;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lib.maintainers.mmkaram ];
+    platforms = lib.platforms.unix;
   };
 }
