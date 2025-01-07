From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/34] openbsd.libexecinfo: init
Date: Tue, 07 Jan 2025 06:32:34 +0000
Message-ID: <371699.patch.8607e0063b15@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699/commits/8607e0063b1540a9045b019d6ad1c8eac2783da0
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/openbsd/pkgs/libc.nix    |  2 ++
 .../bsd/openbsd/pkgs/libexecinfo.nix          | 22 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
index db49e28ec7e3..7bb0516729d0 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libc.nix
@@ -7,6 +7,7 @@
   libm,
   librpcsvc,
   libutil,
+  libexecinfo,
   rtld,
   version,
 }:
@@ -36,6 +37,7 @@ symlinkJoin rec {
           librthread
           librpcsvc
           libutil
+          libexecinfo
         ]
         ++ (lib.optional (!stdenvNoLibc.hostPlatform.isStatic) rtld)
       );
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
new file mode 100644
index 000000000000..245615cc8d87
--- /dev/null
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/libexecinfo.nix
@@ -0,0 +1,22 @@
+{
+  lib,
+  mkDerivation,
+}:
+
+mkDerivation {
+  path = "gnu/lib/libexecinfo";
+  extraPaths = [
+    "gnu/llvm/libunwind"
+    "gnu/llvm/libcxx"
+    "gnu/lib/libcxx"
+  ];
+
+  libcMinimal = true;
+
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  meta.platforms = lib.platforms.openbsd;
+}
