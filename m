From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] celeste64: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:16 +0000
Message-ID: <396168.patch.7a54a8ecfb9e@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/7a54a8ecfb9ef37bd130ec29da3b0c573d01823a
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/celeste64/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index e24921723e4b..e2d96d8ceba2 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -1,4 +1,5 @@
 {
+  config,
   lib,
   buildDotnetModule,
   dotnetCorePackages,
@@ -15,7 +16,7 @@
   xorg,
   libxkbcommon,
   libdrm,
-  withSELinux ? false,
+  withSELinux ? config.selinuxSupport,
 }:
 
 buildDotnetModule rec {
