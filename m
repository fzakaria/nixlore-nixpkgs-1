From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] pocl: add setupHook to specifies directory to scan for ICDs
Date: Mon, 14 Apr 2025 19:45:18 +0000
Message-ID: <398653.patch.80d7975dd7e0@nixpkgs.nixlore.dev>
In-Reply-To: <398653@nixpkgs.nixlore.dev>
References: <398653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398653/commits/80d7975dd7e0cb65c09b11ab78dd5297f1a76b07
X-GitHub-Login: qbisi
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
