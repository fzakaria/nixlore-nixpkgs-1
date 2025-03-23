From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openroad: pin Boost 1.86
Date: Sun, 23 Mar 2025 12:09:56 +0000
Message-ID: <392359.patch.38dbba129969@nixpkgs.nixlore.dev>
In-Reply-To: <392359@nixpkgs.nixlore.dev>
References: <392359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392359/commits/38dbba1299693d3a6447820aad092d608ce3d1a6
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/openroad/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/electronics/openroad/default.nix b/pkgs/applications/science/electronics/openroad/default.nix
index e6278d57f160..e525170c124e 100644
--- a/pkgs/applications/science/electronics/openroad/default.nix
+++ b/pkgs/applications/science/electronics/openroad/default.nix
@@ -9,7 +9,8 @@
   git,
   python3,
   swig,
-  boost,
+  # pin Boost 1.86 due to use of asio::io_service
+  boost186,
   cbc, # for clp
   cimg,
   clp, # for or-tools
@@ -70,7 +71,7 @@ mkDerivation rec {
   ];
 
   buildInputs = [
-    boost
+    boost186
     cbc
     cimg
     clp
