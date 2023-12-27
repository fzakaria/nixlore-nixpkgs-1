From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cnijfilter_2_80: disable fortify3 hardening
Date: Wed, 27 Dec 2023 21:13:20 +0000
Message-ID: <277174.patch.b27db1a1e968@nixpkgs.nixlore.dev>
In-Reply-To: <277174@nixpkgs.nixlore.dev>
References: <277174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277174/commits/b27db1a1e9685eb3f2555b56db29be66e72abe67
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the cups filter crashes with hardening

Fixes https://github.com/NixOS/nixpkgs/issues/276125

(cherry picked from commit d4c1c32dc51cecccc7a90b266e6d760e35d7728e)
---
 pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
index 2b7e416eafef..1a573c032e7f 100644
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
@@ -100,6 +100,10 @@ stdenv.mkDerivation {
      them, it undoes the --set-rpath.  this prevents that. */
   dontPatchELF = true;
 
+  # fortify hardening makes the filter crash
+  # https://github.com/NixOS/nixpkgs/issues/276125
+  hardeningDisable = [ "fortify3" ];
+
   meta = with lib; {
     description = "Canon InkJet printer drivers for the iP5400, MP520, MP210, MP140, iP3500, and MP610 series.  (MP520 drivers also work for MX700.)";
     homepage = "http://support-asia.canon-asia.com/content/EN/0100084101.html";
