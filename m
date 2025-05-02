From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/xmpp: add optional dependencies for xep_0363 plugin
Date: Fri, 02 May 2025 21:07:58 +0000
Message-ID: <403744.patch.8e166f7ad222@nixpkgs.nixlore.dev>
In-Reply-To: <403744@nixpkgs.nixlore.dev>
References: <403744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403744/commits/8e166f7ad2228c9813b07f6789f4db66d502469f
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xmpp/xmpp-sendmessage.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/xmpp/xmpp-sendmessage.nix b/nixos/tests/xmpp/xmpp-sendmessage.nix
index 9684fd4a6121..3503963e3cee 100644
--- a/nixos/tests/xmpp/xmpp-sendmessage.nix
+++ b/nixos/tests/xmpp/xmpp-sendmessage.nix
@@ -18,9 +18,11 @@ writeScriptBin "send-message" ''
   #!${
     (python3.withPackages (
       ps:
+      with ps;
       [
-        ps.slixmpp
+        slixmpp
       ]
+      ++ slixmpp.optional-dependencies.xep-0363
     )).interpreter
   }
   import logging
