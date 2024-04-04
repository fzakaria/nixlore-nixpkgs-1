From: "Jan Riedel" <git@rjan.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jetbrains.gateway: add libgcc to fix build
Date: Thu, 04 Apr 2024 20:13:50 +0000
Message-ID: <301635.patch.676aeada576a@nixpkgs.nixlore.dev>
In-Reply-To: <301635@nixpkgs.nixlore.dev>
References: <301635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301635/commits/676aeada576ae093164658837b96c4c746080761
X-GitHub-Login: rjandev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/jetbrains/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index c77f06d65c29..fa055bd83050 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -141,7 +141,10 @@ rec {
     extraBuildInputs = [ libgcc libr stdenv.cc.cc ];
   };
 
-  gateway = mkJetBrainsProduct { pname = "gateway"; };
+  gateway = mkJetBrainsProduct {
+    pname = "gateway";
+    extraBuildInputs = [ libgcc ];
+  };
 
   goland = (mkJetBrainsProduct {
     pname = "goland";
