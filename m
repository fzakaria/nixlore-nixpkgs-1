From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svp: fix fhsenv version
Date: Sun, 08 Dec 2024 11:19:50 +0000
Message-ID: <363180.patch.43909072f7ad@nixpkgs.nixlore.dev>
In-Reply-To: <363180@nixpkgs.nixlore.dev>
References: <363180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363180/commits/43909072f7adca08484294f45245aa32a4984845
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svp/package.nix b/pkgs/by-name/sv/svp/package.nix
index 41c20ed0a48f..ccfa44fb24ce 100644
--- a/pkgs/by-name/sv/svp/package.nix
+++ b/pkgs/by-name/sv/svp/package.nix
@@ -99,7 +99,8 @@ let
   };
 
   fhs = buildFHSEnv {
-    name = "SVPManager";
+    pname = "SVPManager";
+    inherit (svp-dist) version;
     targetPkgs = pkgs: libraries;
     runScript = "${svp-dist}/opt/SVPManager";
     unshareUser = false;
