From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yaziPlugins.nord: init at 0-unstable-2025-05-14
Date: Wed, 14 May 2025 21:24:23 +0000
Message-ID: <407170.patch.c017114e8316@nixpkgs.nixlore.dev>
In-Reply-To: <407170@nixpkgs.nixlore.dev>
References: <407170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407170/commits/c017114e8316c74ec1405fcc143bba25ca53493b
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/plugins/nord/default.nix | 23 +++++++++++++++++++
 1 file changed, 23 insertions(+)
 create mode 100644 pkgs/by-name/ya/yazi/plugins/nord/default.nix

diff --git a/pkgs/by-name/ya/yazi/plugins/nord/default.nix b/pkgs/by-name/ya/yazi/plugins/nord/default.nix
new file mode 100644
index 000000000000..5bb867500c5e
--- /dev/null
+++ b/pkgs/by-name/ya/yazi/plugins/nord/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkYaziPlugin,
+}:
+mkYaziPlugin {
+  pname = "nord.yazi";
+  version = "0-unstable-2025-05-14";
+
+  src = fetchFromGitHub {
+    owner = "stepbrobd";
+    repo = "nord.yazi";
+    rev = "0f8eff4367021be1b741391d98853fbd1a34baf9";
+    hash = "sha256-bcYIbKFU1bvGRS6lgEBMe2jT13bECYgQATuh3QKmhQE=";
+  };
+
+  meta = {
+    description = "nordic yazi";
+    homepage = "https://github.com/stepbrobd/nord.yazi";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ stepbrobd ];
+  };
+}
