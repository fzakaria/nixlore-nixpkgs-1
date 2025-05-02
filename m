From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/xmpp: fix after xmpp >= 1.9
Date: Fri, 02 May 2025 21:07:59 +0000
Message-ID: <403744.patch.b80cb24a08d8@nixpkgs.nixlore.dev>
In-Reply-To: <403744@nixpkgs.nixlore.dev>
References: <403744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403744/commits/b80cb24a08d8ae2b82dd6cb88f3394b3feff1cf5
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ClientXMPP.process` is gone but trivial to diy in our case.

see https://slixmpp.readthedocs.io/en/latest/howto/remove_process.html
---
 nixos/tests/xmpp/xmpp-sendmessage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/xmpp/xmpp-sendmessage.nix b/nixos/tests/xmpp/xmpp-sendmessage.nix
index 3503963e3cee..21f471261cc6 100644
--- a/nixos/tests/xmpp/xmpp-sendmessage.nix
+++ b/nixos/tests/xmpp/xmpp-sendmessage.nix
@@ -98,7 +98,7 @@ writeScriptBin "send-message" ''
       # MUC
       ct.register_plugin('xep_0045')
       ct.connect(("${connectTo}", 5222))
-      ct.process(forever=False)
+      ct.loop.run_until_complete(ct.disconnected)
 
       if not ct.test_succeeded:
           sys.exit(1)
