From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] openbsd.disklabel: init
Date: Wed, 12 Feb 2025 18:35:21 +0000
Message-ID: <381515.patch.ebe60dfbbed0@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/ebe60dfbbed03e89ca995474c5cf0cf07c9604c8
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bsd/openbsd/pkgs/disklabel/package.nix          | 13 +++++++++++++
 1 file changed, 13 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
new file mode 100644
index 000000000000..56d8c67af8fd
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/disklabel/package.nix
@@ -0,0 +1,13 @@
+{
+  lib,
+  mkDerivation,
+  mandoc,
+}:
+mkDerivation {
+  path = "sbin/disklabel";
+  extraNativeBuildInputs = [
+    mandoc
+  ];
+  meta.platforms = lib.platforms.openbsd;
+  meta.mainProgram = "disklabel";
+}
