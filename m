From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] hwinfo: add version test
Date: Mon, 19 Aug 2024 20:37:04 +0000
Message-ID: <335909.patch.6b2274d685a4@nixpkgs.nixlore.dev>
In-Reply-To: <335909@nixpkgs.nixlore.dev>
References: <335909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335909/commits/6b2274d685a4a646acc96a46dc3b35687487b777
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwinfo/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/hw/hwinfo/package.nix b/pkgs/by-name/hw/hwinfo/package.nix
index acc8586cf4a9..407a32567487 100644
--- a/pkgs/by-name/hw/hwinfo/package.nix
+++ b/pkgs/by-name/hw/hwinfo/package.nix
@@ -8,6 +8,7 @@
   perl,
   kmod,
   systemdMinimal,
+  testers,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -60,6 +61,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "DESTDIR=$(out)" ];
 
+  passthru.tests = {
+    version = testers.testVersion { package = finalAttrs.finalPackage; };
+  };
+
   meta = with lib; {
     description = "Hardware detection tool from openSUSE";
     license = licenses.gpl2Only;
