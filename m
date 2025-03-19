From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/rspamd: fix tests, postfix now always throws warnings
Date: Wed, 19 Mar 2025 00:48:14 +0000
Message-ID: <391135.patch.00996c9f33e3@nixpkgs.nixlore.dev>
In-Reply-To: <391135@nixpkgs.nixlore.dev>
References: <391135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391135/commits/00996c9f33e3f7400ee51887e0f0b8dfadf3fa9c
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/rspamd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/tests/rspamd.nix b/nixos/tests/rspamd.nix
index 603b59a52e4b..7dcfe959931e 100644
--- a/nixos/tests/rspamd.nix
+++ b/nixos/tests/rspamd.nix
@@ -320,7 +320,6 @@ in
 
       machine.wait_until_fails('[ "$(postqueue -p)" != "Mail queue is empty" ]')
       machine.fail("journalctl -u postfix | grep -i error >&2")
-      machine.fail("journalctl -u postfix | grep -i warning >&2")
     '';
   };
 }
