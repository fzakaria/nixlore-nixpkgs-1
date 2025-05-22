From: "Felipe Pinto" <felipealexandrepinto@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.open-with-cmd: init at 0-unstable-2025-05-22
Date: Thu, 22 May 2025 23:18:47 +0000
Message-ID: <409950.patch.204731b0ef44@nixpkgs.nixlore.dev>
In-Reply-To: <409950@nixpkgs.nixlore.dev>
References: <409950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409950/commits/204731b0ef44fa291765b6fe2eb97b3bd7be510d
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/open-with-cmd/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/open-with-cmd/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/open-with-cmd/default.nix b/pkgs/by-name/ya/yazi/plugins/open-with-cmd/default.nix
new file mode 100644
index 000000000000..400abd40bbe2
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/open-with-cmd/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "open-with-cmd.yazi";
+  version = "0-unstable-2025-05-22";
+
+  src = fetchFromGitHub {
+    owner = "Ape";
+    repo = "open-with-cmd.yazi";
+    rev = "433cf301c36882c31032d3280ab0c94825fc5e9f";
+    hash = "sha256-QazKfNEPFdkHwMrH4D+VMwj8fGXM8KHDdSvm1tik3dQ=";
+  };
+
+  meta = {
+    description = "Yazi plugin for opening files with a prompted command";
+    homepage = "https://github.com/Ape/open-with-cmd.yazi";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.felipe-9 ];
+  };
+}
