From: "Cryo" <cryo@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dns-over-https: init at 2.3.7
Date: Sun, 15 Dec 2024 08:38:41 +0000
Message-ID: <365313.patch.64372b2717f6@nixpkgs.nixlore.dev>
In-Reply-To: <365313@nixpkgs.nixlore.dev>
References: <365313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365313/commits/64372b2717f694d3395857626ab97920e12342ff
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-over-https/package.nix | 40 ++++++++++++++++++++++
 1 file changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/dn/dns-over-https/package.nix

diff --git a/pkgs/by-name/dn/dns-over-https/package.nix b/pkgs/by-name/dn/dns-over-https/package.nix
new file mode 100644
index 000000000000..73998f2b96c4
--- /dev/null
+++ b/pkgs/by-name/dn/dns-over-https/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildGoModule,
+  nix-update-script,
+}:
+buildGoModule rec {
+  pname = "dns-over-https";
+  version = "2.3.7";
+
+  src = fetchFromGitHub {
+    owner = "m13253";
+    repo = "dns-over-https";
+    tag = "v${version}";
+    hash = "sha256-3mg4kDlIqv+psQU/FxA9TksGVAYaOymEDpAhMBZuqKI=";
+  };
+
+  vendorHash = "sha256-Dun1HWjV44PTpnijWBpGXqmKxtUw+Qu8rqsyMhEpkb4=";
+
+  ldflags = [
+    "-w"
+    "-s"
+  ];
+
+  subPackages = [
+    "doh-client"
+    "doh-server"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    homepage = "https://github.com/m13253/dns-over-https";
+    changelog = "https://github.com/m13253/dns-over-https/releases/tag/v${version}";
+    description = "High performance DNS over HTTPS client & server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ cryo ];
+    platforms = lib.platforms.all;
+  };
+}
