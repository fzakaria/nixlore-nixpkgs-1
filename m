From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] oddjob: add nixosTests to passthru.tests
Date: Sat, 06 Apr 2024 22:05:33 +0000
Message-ID: <302195.patch.e3cd9db7924a@nixpkgs.nixlore.dev>
In-Reply-To: <302195@nixpkgs.nixlore.dev>
References: <302195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302195/commits/e3cd9db7924a6506a3fe6cba8df5ed7f8eb33980
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/oddjob/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
index bcbea9086488..ac2f3ce4e328 100644
--- a/pkgs/os-specific/linux/oddjob/default.nix
+++ b/pkgs/os-specific/linux/oddjob/default.nix
@@ -4,6 +4,7 @@
 , autoreconfHook
 , dbus
 , libxml2
+, nixosTests
 , pam
 , pkg-config
 , systemd
@@ -49,6 +50,13 @@ stdenv.mkDerivation rec {
       --replace "globals.selinux_enabled" "FALSE"
   '';
 
+  # Requires a dbus-daemon environment
+  doCheck = false;
+
+  passthru.tests = {
+    inherit (nixosTests) oddjobd;
+  };
+
   meta = with lib; {
     description = "Odd Job Daemon";
     homepage = "https://pagure.io/oddjob";
