From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests/frigate: test login
Date: Mon, 26 Aug 2024 04:08:35 +0000
Message-ID: <337388.patch.9e01f2b6acad@nixpkgs.nixlore.dev>
In-Reply-To: <337388@nixpkgs.nixlore.dev>
References: <337388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337388/commits/9e01f2b6acaded4ebd267420dc160334a0226441
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/frigate.nix | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/frigate.nix b/nixos/tests/frigate.nix
index e3679e3f07a3..ecbc68d36431 100644
--- a/nixos/tests/frigate.nix
+++ b/nixos/tests/frigate.nix
@@ -5,7 +5,7 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
   meta.maintainers = with lib.maintainers; [ hexa ];
 
   nodes = {
-    machine = { config, ... }: {
+    machine = {
       services.frigate = {
         enable = true;
 
@@ -44,20 +44,29 @@ import ./make-test-python.nix ({ pkgs, lib, ...} :
           Restart = "always";
         };
       };
+
+      environment.systemPackages = with pkgs; [ httpie ];
     };
   };
 
   testScript = ''
     start_all()
 
+    # wait until frigate is up
     machine.wait_for_unit("frigate.service")
-
-    # Frigate startup
     machine.wait_for_open_port(5001)
-    machine.wait_until_succeeds("journalctl -u frigate.service -o cat | grep -q 'Created a default user'")
 
-    #machine.log(machine.succeed("curl -vvv --fail http://localhost/api/version")[1])
+    # extract admin password from logs
+    machine.wait_until_succeeds("journalctl -u frigate.service -o cat | grep -q 'Password: '")
+    password = machine.execute("journalctl -u frigate.service -o cat | grep -oP '([a-f0-9]{32})'")[1]
+
+    # login and store session
+    machine.log(machine.succeed(f"http --check-status --session=frigate post http://localhost/api/login user=admin password={password}"))
+
+    # make authenticated api requested
+    machine.log(machine.succeed("http --check-status --session=frigate get http://localhost/api/version"))
 
+    # wait for a recording to appear
     machine.wait_for_file("/var/cache/frigate/test@*.mp4")
   '';
 })
