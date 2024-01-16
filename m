From: "Taeer Bar-Yam" <taeer.bar-yam@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/20] log actual rebuild command
Date: Tue, 16 Jan 2024 14:24:44 +0000
Message-ID: <281331.patch.054cdb6e8669@nixpkgs.nixlore.dev>
In-Reply-To: <281331@nixpkgs.nixlore.dev>
References: <281331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281331/commits/054cdb6e866989fd9c269c09e7b8219af61c775c
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/driver.py | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/driver.py b/nixos/lib/test-driver/test_driver/driver.py
index 28648c2779f8..f28f407ab4d0 100644
--- a/nixos/lib/test-driver/test_driver/driver.py
+++ b/nixos/lib/test-driver/test_driver/driver.py
@@ -123,7 +123,8 @@ class Driver:
         if cmd is None:
             cmd = self.rebuild_cmd
         if cmd is not None:
-            subprocess.run(cmd, shell=True, check=True)
+            with self.logger.nested(f"rebuilding test with `{cmd}`"):
+                subprocess.run(cmd, shell=True, check=True, stdout=sys.stderr.buffer)
 
         tmp_dir = get_tmp_dir()
 
