From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos/tests/switch-test: simplify `enableNg` setting
Date: Thu, 05 Sep 2024 07:07:09 +0000
Message-ID: <339727.patch.73f34448ca92@nixpkgs.nixlore.dev>
In-Reply-To: <339727@nixpkgs.nixlore.dev>
References: <339727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339727/commits/73f34448ca92e639620fa2ec9b9b0e092f4de443
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/switch-test.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/nixos/tests/switch-test.nix b/nixos/tests/switch-test.nix
index d90e5bb088ce..462f4247789e 100644
--- a/nixos/tests/switch-test.nix
+++ b/nixos/tests/switch-test.nix
@@ -48,10 +48,7 @@ in {
 
   nodes = {
     machine = { pkgs, lib, ... }: {
-      system.switch = {
-        enable = !ng;
-        enableNg = ng;
-      };
+      system.switch.enableNg = ng;
 
       environment.systemPackages = [ pkgs.socat ]; # for the socket activation stuff
       users.mutableUsers = false;
