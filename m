From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nchat: 3.67 -> 4.13
Date: Wed, 06 Mar 2024 18:38:31 +0000
Message-ID: <293828.patch.0d1ecdafe58e@nixpkgs.nixlore.dev>
In-Reply-To: <293828@nixpkgs.nixlore.dev>
References: <293828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293828/commits/0d1ecdafe58e596def2ad3a0ca85212073acd25a
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/nchat/default.nix  | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/nchat/default.nix b/pkgs/applications/networking/instant-messengers/nchat/default.nix
index 51b704f5bc7b..b56828f717af 100644
--- a/pkgs/applications/networking/instant-messengers/nchat/default.nix
+++ b/pkgs/applications/networking/instant-messengers/nchat/default.nix
@@ -5,18 +5,20 @@
 
 stdenv.mkDerivation rec {
   pname = "nchat";
-  version = "3.67";
+  version = "4.13";
 
   src = fetchFromGitHub {
     owner = "d99kris";
     repo = "nchat";
     rev = "v${version}";
-    hash = "sha256-PhvZejtSoDptzoMP5uIe6T0Ws/bQQXVuYH9uoZo3JsI=";
+    hash = "sha256-dWoKHT1S68DlmXvcFQxBrVkGnIl9GW7zUov7untne8w=";
   };
 
   postPatch = ''
     substituteInPlace lib/tgchat/ext/td/CMakeLists.txt \
-      --replace "get_git_head_revision" "#get_git_head_revision"
+      --replace-warn "get_git_head_revision" "#get_git_head_revision"
+    substituteInPlace lib/tgchat/ext/td/td/telegram/Client.h \
+      --replace-warn '#include "td/telegram/td_api.h"' ""
   '';
 
   nativeBuildInputs = [ cmake gperf ];
@@ -30,10 +32,6 @@ stdenv.mkDerivation rec {
     zlib
   ] ++ lib.optionals stdenv.isDarwin [ AppKit Cocoa Foundation ];
 
-  cmakeFlags = [
-    "-DHAS_WHATSAPP=OFF" # go module build required
-  ];
-
   meta = with lib; {
     description = "Terminal-based chat client with support for Telegram and WhatsApp";
     homepage = "https://github.com/d99kris/nchat";
