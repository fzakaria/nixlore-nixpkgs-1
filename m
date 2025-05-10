From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] yaziPlugins.smart-paste: init at 0-unstable-2025-04-27
Date: Sat, 10 May 2025 14:51:29 +0000
Message-ID: <405911.patch.95fa8bd4f48d@nixpkgs.nixlore.dev>
In-Reply-To: <405911@nixpkgs.nixlore.dev>
References: <405911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405911/commits/95fa8bd4f48d798b8e82fcb2cf4b201544409837
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ya/yazi/plugins/smart-paste/default.nix   | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/smart-paste/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/smart-paste/default.nix b/pkgs/by-name/ya/yazi/plugins/smart-paste/default.nix
new file mode 100644
index 000000000000..46267c784215
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/smart-paste/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "smart-paste.yazi";
+  version = "0-unstable-2025-04-27";
+
+  src = fetchFromGitHub {
+    owner = "yazi-rs";
+    repo = "plugins";
+    rev = "864a0210d9ba1e8eb925160c2e2a25342031d8d3";
+    hash = "sha256-m3709h7/AHJAtoJ3ebDA40c77D+5dCycpecprjVqj/k=";
+  };
+
+  meta = {
+    description = "Previewing archive contents with smart-filter";
+    homepage = "https://github.com/yazi-rs/plugins/tree/main/smart-paste.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ khaneliman ];
+  };
+}
