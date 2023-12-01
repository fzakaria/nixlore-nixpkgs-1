From: "Tomas Antonio Lopez" <entropy.overseer@entropic.network>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] nixosTests.sourcehut: configure Hut for direct API interaction
Date: Fri, 01 Dec 2023 00:16:19 +0000
Message-ID: <271324.patch.effb6bd756df@nixpkgs.nixlore.dev>
In-Reply-To: <271324@nixpkgs.nixlore.dev>
References: <271324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271324/commits/effb6bd756dfff8c88d635f346415cea6f4ddf96
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/sourcehut/sourcehut.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/sourcehut/sourcehut.nix b/nixos/tests/sourcehut/sourcehut.nix
index 20885efdfed0..58a9c3262a73 100644
--- a/nixos/tests/sourcehut/sourcehut.nix
+++ b/nixos/tests/sourcehut/sourcehut.nix
@@ -121,6 +121,7 @@ in
     };
 
     environment.systemPackages = with pkgs; [
+      hut # For interacting with the Sourcehut APIs via CLI
       (callPackage ./srht-gen-oauth-tok.nix { }) # To automatically generate OAuth tokens
     ];
   };
@@ -129,6 +130,12 @@ in
     let
       userName = "nixos-test";
       userPass = "AutoNixosTestPwd";
+      hutConfig = pkgs.writeText "hut-config" ''
+        instance "${domain}" {
+          # Will be replaced at runtime with the generated token
+          access-token "OAUTH-TOKEN"
+        }
+      '';
     in
     ''
       start_all()
@@ -148,7 +155,9 @@ in
 
       ## Obtain a OAuth token to be used for querying APIs directly
       (_, token) = machine.execute("srht-gen-oauth-tok -i ${domain} -q ${userName} ${userPass}")
-      print(token)
+      token = token.strip().replace("/", r"\\/") # Escape slashes in token before passing it to sed
+      machine.execute("mkdir -p ~/.config/hut/")
+      machine.execute("sed s/OAUTH-TOKEN/" + token + "/ ${hutConfig} > ~/.config/hut/config")
 
       # Testing buildsrht
       machine.wait_for_unit("buildsrht.service")
