From: "lordkekz" <lordkekz@lkekz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/syncthing: Add messages for test assertions
Date: Fri, 25 Apr 2025 21:54:27 +0000
Message-ID: <401900.patch.eef824f3d093@nixpkgs.nixlore.dev>
In-Reply-To: <401900@nixpkgs.nixlore.dev>
References: <401900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401900/commits/eef824f3d09313339eb090703f23930cde6e56ca
X-GitHub-Login: lordkekz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/syncthing/init.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/tests/syncthing/init.nix b/nixos/tests/syncthing/init.nix
index 81fb1fe8e5c7..f545badd1cb2 100644
--- a/nixos/tests/syncthing/init.nix
+++ b/nixos/tests/syncthing/init.nix
@@ -29,8 +29,8 @@ in
     machine.wait_for_unit("syncthing-init.service")
     config = machine.succeed("cat /var/lib/syncthing/.config/syncthing/config.xml")
 
-    assert "testFolder" in config
-    assert "${testId}" in config
-    assert "guiUser" in config
+    t.assertIn("testFolder", config, "Test Folder Missing")
+    t.assertIn("${testId}", config, "Test ID Missing")
+    t.assertIn("guiUser", config, "GUI User Missing")
   '';
 }
