From: "Soham S Gumaste" <sgumas2@uic.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] systemd: Disable run0 symlink by default
Date: Tue, 08 Jul 2025 22:29:58 +0000
Message-ID: <423642.patch.3a5a000831db@nixpkgs.nixlore.dev>
In-Reply-To: <423642@nixpkgs.nixlore.dev>
References: <423642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423642/commits/3a5a000831db15c2b8a26a784bdbfbff4932f6bd
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index 5d89887378e7..73e2233800cc 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -151,6 +151,7 @@
   withQrencode ? true,
   withRemote ? !stdenv.hostPlatform.isMusl,
   withResolved ? true,
+  withRun0 ? true,
   withShellCompletions ? true,
   withSysusers ? true,
   withSysupdate ? true,
@@ -834,6 +835,11 @@ stdenv.mkDerivation (finalAttrs: {
     ''
     + lib.optionalString withSysusers ''
       mv $out/lib/sysusers.d $out/example
+    ''
+    + lib.optionalString (!withRun0) ''
+      if test -f $out/bin/run0; then
+         unlink $out/bin/run0
+      fi
     '';
 
   doInstallCheck = true;
