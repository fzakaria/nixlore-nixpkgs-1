From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] uutils-coreutils: add updateScript
Date: Thu, 09 Jan 2025 10:57:46 +0000
Message-ID: <372336.patch.6921c8c947e0@nixpkgs.nixlore.dev>
In-Reply-To: <372336@nixpkgs.nixlore.dev>
References: <372336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372336/commits/6921c8c947e0e908ff66a9c364b2620f4c57127c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 302ea994e8aa..bc86e8166077 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -6,6 +6,7 @@
   cargo,
   python3Packages,
   versionCheckHook,
+  nix-update-script,
 
   prefix ? "uutils-",
   buildMulticallBinary ? true,
@@ -57,6 +58,10 @@ stdenv.mkDerivation rec {
   versionCheckProgramArg = [ "--version" ];
   doInstallCheck = true;
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     description = "Cross-platform Rust rewrite of the GNU coreutils";
     longDescription = ''
