From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/34] openbsd.pfctl: init
Date: Tue, 07 Jan 2025 06:32:26 +0000
Message-ID: <371699.patch.8e0774954d1b@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/8e0774954d1bc7efe0bb91facaaa757313b5910b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/pfctl/package.nix           | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
new file mode 100644
index 000000000000..3754218f80be
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/pfctl/package.nix
@@ -0,0 +1,16 @@
+{
+  mkDerivation,
+  byacc,
+}:
+mkDerivation {
+  path = "sbin/pfctl";
+  extraPaths = [
+    "sys/net"
+  ];
+
+  extraNativeBuildInputs = [
+    byacc
+  ];
+
+  meta.mainProgram = "pfctl";
+}
