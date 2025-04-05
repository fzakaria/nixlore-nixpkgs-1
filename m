From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] systemd: use selinux support flag
Date: Sat, 05 Apr 2025 01:10:12 +0000
Message-ID: <396168.patch.76e12349279c@nixpkgs.nixlore.dev>
In-Reply-To: <396168@nixpkgs.nixlore.dev>
References: <396168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396168/commits/76e12349279c15482eb2a56f0998f043c6ce0fa0
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/systemd/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index c67384b3d938..3b619b943388 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -1,6 +1,7 @@
 {
   stdenv,
   lib,
+  config,
   nixosTests,
   pkgsCross,
   testers,
@@ -57,7 +58,7 @@
   linuxHeaders ? stdenv.cc.libc.linuxHeaders,
   gnutls,
   iptables,
-  withSelinux ? false,
+  withSelinux ? config.selinuxSupport,
   libselinux,
   withLibseccomp ? lib.meta.availableOn stdenv.hostPlatform libseccomp,
   libseccomp,
