From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] flatpak: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:20 +0000
Message-ID: <396168.patch.3815538e1e0f@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/3815538e1e0fd16136cd11eb3621dfadba6ff2c4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flatpak/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatpak/package.nix b/pkgs/by-name/fl/flatpak/package.nix
index 42620c2c4b7d..f5e6fa5a2fa9 100644
--- a/pkgs/by-name/fl/flatpak/package.nix
+++ b/pkgs/by-name/fl/flatpak/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   stdenv,
   pkgsCross,
   appstream,
@@ -75,7 +76,7 @@
   withMan ? withDocbookDocs,
   withP11Kit ? lib.meta.availableOn stdenv.hostPlatform p11-kit,
   withPolkit ? lib.meta.availableOn stdenv.hostPlatform polkit,
-  withSELinuxModule ? false,
+  withSELinuxModule ? config.selinuxSupport,
   withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
 }:
 
