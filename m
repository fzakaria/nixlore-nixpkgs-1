From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] power-profiles-daemon: add updateScript
Date: Tue, 03 Sep 2024 13:05:41 +0000
Message-ID: <339242.patch.0436990db5df@nixpkgs.nixlore.dev>
In-Reply-To: <339242@nixpkgs.nixlore.dev>
References: <339242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339242/commits/0436990db5df100bdd2a845af04fe78532a7eb55
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/power-profiles-daemon/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/po/power-profiles-daemon/package.nix b/pkgs/by-name/po/power-profiles-daemon/package.nix
index cee6fa727890..c1fb546461e4 100644
--- a/pkgs/by-name/po/power-profiles-daemon/package.nix
+++ b/pkgs/by-name/po/power-profiles-daemon/package.nix
@@ -24,6 +24,7 @@
   systemd,
   python3,
   nixosTests,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -124,6 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    updateScript = nix-update-script { };
     tests = {
       nixos = nixosTests.power-profiles-daemon;
     };
