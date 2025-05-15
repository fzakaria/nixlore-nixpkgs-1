From: "Paul TREHIOU" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTest.prowlarr: test API key authentication
Date: Thu, 15 May 2025 07:10:12 +0000
Message-ID: <407270.patch.8fdfd74dd21f@nixpkgs.nixlore.dev>
In-Reply-To: <407270@nixpkgs.nixlore.dev>
References: <407270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407270/commits/8fdfd74dd21f1de9dad6aae270555ac4fe3b90f7
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prowlarr.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/prowlarr.nix b/nixos/tests/prowlarr.nix
index 859ce58b3b1b..3f0cb3d2ca62 100644
--- a/nixos/tests/prowlarr.nix
+++ b/nixos/tests/prowlarr.nix
@@ -12,11 +12,17 @@ import ./make-test-python.nix (
       };
 
     testScript = ''
+      import json
+      from xml.etree import ElementTree
       machine.wait_for_unit("prowlarr.service")
       machine.wait_for_open_port(9696)
-      response = machine.succeed("curl --fail http://localhost:9696/")
-      assert '<title>Prowlarr</title>' in response, "Login page didn't load successfully"
+      response = machine.succeed("curl --fail http://localhost:9696/ping")
+      assert json.loads(response)["status"] == "OK", "Ping API didn't reply with expected content"
       machine.succeed("[ -d /var/lib/prowlarr ]")
+      xml = machine.succeed("cat /var/lib/prowlarr/config.xml")
+      root = ElementTree.fromstring(xml)
+      api_key = root.find("ApiKey").text
+      machine.succeed(f"curl --fail -H 'Authorization: Bearer {api_key}' http://localhost:9696/api/v1/health")
     '';
   }
 )
