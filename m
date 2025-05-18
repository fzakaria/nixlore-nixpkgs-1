From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] digikam: mark as big-paralllel
Date: Sun, 18 May 2025 19:06:19 +0000
Message-ID: <408472.patch.8ef606484807@nixpkgs.nixlore.dev>
In-Reply-To: <408472@nixpkgs.nixlore.dev>
References: <408472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408472/commits/8ef606484807c7ab747402a05791d22c24257f2d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will allocate more resources to the build making sure it completes
in a more reasonable time and not block a build slot for over 3 hours.
---
 pkgs/by-name/di/digikam/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/digikam/package.nix b/pkgs/by-name/di/digikam/package.nix
index 4da34b3c9b68..9c0d01fd5838 100644
--- a/pkgs/by-name/di/digikam/package.nix
+++ b/pkgs/by-name/di/digikam/package.nix
@@ -204,6 +204,9 @@ stdenv.mkDerivation (finalAttrs: {
       --replace "/usr/bin/sqlite3" "${lib.getExe sqlite}"
   '';
 
+  # over 3h in a normal build slot (2 cores
+  requiredSystemFeatures = [ "big-parallel" ];
+
   meta = {
     description = "Photo management application";
     homepage = "https://www.digikam.org/";
