From: =?utf-8?q?L=C3=A9ana_=E6=B1=9F?= <leana.jiang+git@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxmlb: fix installedTest
Date: Fri, 09 May 2025 15:35:00 +0000
Message-ID: <405623.patch.d99390759741@nixpkgs.nixlore.dev>
In-Reply-To: <405623@nixpkgs.nixlore.dev>
References: <405623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405623/commits/d99390759741cf79554bc17addba93a46d80f1c4
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/installed-tests/libxmlb.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/tests/installed-tests/libxmlb.nix b/nixos/tests/installed-tests/libxmlb.nix
index af2bbe9c35e2..f45b97e8341f 100644
--- a/nixos/tests/installed-tests/libxmlb.nix
+++ b/nixos/tests/installed-tests/libxmlb.nix
@@ -2,4 +2,10 @@
 
 makeInstalledTest {
   tested = pkgs.libxmlb;
+
+  testConfig = {
+    environment.variables = {
+      G_TEST_SRCDIR = "${pkgs.libxmlb.installedTests}/libexec/installed-tests/libxmlb";
+    };
+  };
 }
