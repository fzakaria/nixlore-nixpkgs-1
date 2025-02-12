From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] kakoune-cr: fix build
Date: Wed, 12 Feb 2025 23:23:23 +0000
Message-ID: <381592.patch.75fb979c5e46@nixpkgs.nixlore.dev>
In-Reply-To: <381592@nixpkgs.nixlore.dev>
References: <381592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381592/commits/75fb979c5e4634879d9cb53bf713b717574a4a1b
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/kakoune-cr/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
index 01b3b04e2646..8ce871205455 100644
--- a/pkgs/tools/misc/kakoune-cr/default.nix
+++ b/pkgs/tools/misc/kakoune-cr/default.nix
@@ -47,6 +47,8 @@ crystal.buildCrystalPackage rec {
     $out/bin/kcr --help
   '';
 
+  dontCheckForBrokenSymlinks = true;
+
   meta = {
     homepage = "https://github.com/alexherbo2/kakoune.cr";
     description = "Command-line tool for Kakoune";
