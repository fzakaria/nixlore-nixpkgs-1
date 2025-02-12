From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.procstat: init
Date: Wed, 12 Feb 2025 04:36:16 +0000
Message-ID: <381354.patch.04f65893c48b@nixpkgs.nixlore.dev>
In-Reply-To: <381354@nixpkgs.nixlore.dev>
References: <381354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381354/commits/04f65893c48ba3b0d988c826d54b20e4d5e80830
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os-specific/bsd/freebsd/pkgs/procstat.nix | 24 +++++++++++++++++++
 1 file changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix b/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix
new file mode 100644
index 000000000000..a5444442b596
--- /dev/null
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/procstat.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  mkDerivation,
+  libxo,
+  libsbuf,
+}:
+mkDerivation {
+  path = "usr.bin/procstat";
+  buildInputs = [
+    libxo
+    libsbuf
+  ];
+
+  outputs = [
+    "out"
+    "man"
+    "debug"
+  ];
+
+  MK_TESTS = "no";
+
+  meta.platforms = lib.platforms.freebsd;
+  meta.mainProgram = "procstat";
+}
