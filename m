From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/glance: fix version check
Date: Fri, 21 Mar 2025 07:30:57 +0000
Message-ID: <391745.patch.18ee8ce65242@nixpkgs.nixlore.dev>
In-Reply-To: <391745@nixpkgs.nixlore.dev>
References: <391745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391745/commits/18ee8ce65242d69533e9fea1a4c1d0fb91eba0ec
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/glance.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/glance.nix b/nixos/tests/glance.nix
index 83cc5fc5bd1d..455ef0868513 100644
--- a/nixos/tests/glance.nix
+++ b/nixos/tests/glance.nix
@@ -40,7 +40,7 @@
     machine_custom_port.wait_for_open_port(5678)
 
     soup = BeautifulSoup(machine_default.succeed("curl http://localhost:8080"))
-    expected_version = "${config.nodes.machine_default.services.glance.package.version}"
+    expected_version = "v${config.nodes.machine_default.services.glance.package.version}"
     assert any(a.text == expected_version for a in soup.select(".footer a"))
   '';
 
