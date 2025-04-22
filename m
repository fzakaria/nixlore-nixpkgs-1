From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] pocl: add setupHook to specifies directory to scan for ICDs
Date: Tue, 22 Apr 2025 01:04:00 +0000
Message-ID: <400707.patch.072302cf6b61@nixpkgs.nixlore.dev>
In-Reply-To: <400707@nixpkgs.nixlore.dev>
References: <400707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400707/commits/072302cf6b614f1bf815728bd5305c49822cd24b
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds a setup hook that sets the OCL_ICD_VENDORS environment variable
to point to a directory containing ICD (Installable Client Driver) files.

These files define the available OpenCL backends, allowing other OpenCL
applications to detect and use the appropriate drivers in sandbox environment.
---
 pkgs/by-name/po/pocl/package.nix   | 2 ++
 pkgs/by-name/po/pocl/setup-hook.sh | 6 ++++++
 2 files changed, 8 insertions(+)
 create mode 100644 pkgs/by-name/po/pocl/setup-hook.sh

diff --git a/pkgs/by-name/po/pocl/package.nix b/pkgs/by-name/po/pocl/package.nix
index ff5e71d99904..9f363a9de504 100644
--- a/pkgs/by-name/po/pocl/package.nix
+++ b/pkgs/by-name/po/pocl/package.nix
@@ -80,6 +80,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  setupHook = ./setup-hook.sh;
+
   meta = {
     description = "A portable open source (MIT-licensed) implementation of the OpenCL standard";
     homepage = "http://portablecl.org";
diff --git a/pkgs/by-name/po/pocl/setup-hook.sh b/pkgs/by-name/po/pocl/setup-hook.sh
new file mode 100644
index 000000000000..986297516b75
--- /dev/null
+++ b/pkgs/by-name/po/pocl/setup-hook.sh
@@ -0,0 +1,6 @@
+preCheckHooks+=('setupPoclCheck')
+preInstallCheckHooks+=('setupPoclCheck')
+
+setupPoclCheck () {
+  export OCL_ICD_VENDORS="@out@/etc/OpenCL/vendors"
+}
