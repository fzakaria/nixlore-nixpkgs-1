From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] openbsd.fdisk: init
Date: Wed, 12 Feb 2025 18:35:18 +0000
Message-ID: <381515.patch.4864e3583e9e@nixpkgs.nixlore.dev>
In-Reply-To: <381515@nixpkgs.nixlore.dev>
References: <381515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381515/commits/4864e3583e9e8ceee534ccc13d18216bc9616e4b
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
new file mode 100644
index 000000000000..caea3191d387
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/fdisk.nix
@@ -0,0 +1,11 @@
+{
+  lib,
+  mkDerivation,
+  mandoc,
+}:
+mkDerivation {
+  path = "sbin/fdisk";
+  extraNativeBuildInputs = [ mandoc ];
+  meta.mainProgram = "fdisk";
+  meta.platforms = lib.platforms.openbsd;
+}
