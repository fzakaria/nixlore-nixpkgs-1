From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conserver: fix cross compilation
Date: Wed, 30 Oct 2024 13:52:36 +0000
Message-ID: <352378.patch.230e331cd2a6@nixpkgs.nixlore.dev>
In-Reply-To: <352378@nixpkgs.nixlore.dev>
References: <352378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352378/commits/230e331cd2a64271748c25cae9c071a3cbed01a3
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/conserver/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/tools/misc/conserver/default.nix b/pkgs/tools/misc/conserver/default.nix
index ca066c834b8a..1c550033c3ea 100644
--- a/pkgs/tools/misc/conserver/default.nix
+++ b/pkgs/tools/misc/conserver/default.nix
@@ -53,6 +53,13 @@ stdenv.mkDerivation rec {
   # Disabled due to exist upstream cases failing 8/15 tests
   doCheck = false;
 
+  postPatch = ''
+    # install -s calls the wrong strip program when cross compiling
+    substituteInPlace \
+      console/Makefile.in conserver/Makefile.in autologin/Makefile.in contrib/chat/Makefile.in \
+      --replace-fail "@INSTALL_PROGRAM@ -s" "@INSTALL_PROGRAM@"
+  '';
+
   meta = with lib; {
     homepage = "https://www.conserver.com/";
     description = "Application that allows multiple users to watch a serial console at the same time";
