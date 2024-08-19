From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] backintime: fix backintime-askpass
Date: Mon, 19 Aug 2024 06:06:05 +0000
Message-ID: <335738.patch.162dd80fe94e@nixpkgs.nixlore.dev>
In-Reply-To: <335738@nixpkgs.nixlore.dev>
References: <335738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335738/commits/162dd80fe94e6fbce85e351f8a1a14b74d8b8bc7
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/sync/backintime/common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/sync/backintime/common.nix b/pkgs/applications/networking/sync/backintime/common.nix
index 95594dc93cb7..087b415c241f 100644
--- a/pkgs/applications/networking/sync/backintime/common.nix
+++ b/pkgs/applications/networking/sync/backintime/common.nix
@@ -29,7 +29,7 @@ in stdenv.mkDerivation rec {
     substituteInPlace configure \
       --replace-fail "/.." "" \
       --replace-fail "share/backintime" "${python'.sitePackages}/backintime"
-    substituteInPlace "backintime" \
+    substituteInPlace "backintime" "backintime-askpass" \
       --replace-fail "share" "${python'.sitePackages}"
   '';
 
