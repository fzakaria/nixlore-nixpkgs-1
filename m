From: "Sergei Lukianov" <me@slukjanov.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: 7.4 -> 7.5
Date: Thu, 01 May 2025 03:43:16 +0000
Message-ID: <403210.patch.7415053b3c3a@nixpkgs.nixlore.dev>
In-Reply-To: <403210@nixpkgs.nixlore.dev>
References: <403210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403210/commits/7415053b3c3a5f8ed920db39452086acb295d2fe
X-GitHub-Login: Frostman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Big update for the smartmontools. One of the biggest highlights is support
for NVMe self-test and many new HDDs/SSDs added to the database.

Changelog: https://www.smartmontools.org/browser/tags/RELEASE_7_5/smartmontools/NEWS
Tickets: https://www.smartmontools.org/query?milestone=Release+7.5

Signed-off-by: Sergei Lukianov <me@slukjanov.name>
---
 pkgs/by-name/sm/smartmontools/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index a08ab722aeec..dbb319ff8d5c 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -11,11 +11,11 @@
 }:
 
 let
-  dbrev = "5661";
-  drivedbBranch = "RELEASE_7_3_DRIVEDB";
+  dbrev = "5714";
+  drivedbBranch = "RELEASE_7_5_DRIVEDB";
   driverdb = fetchurl {
     url = "https://sourceforge.net/p/smartmontools/code/${dbrev}/tree/branches/${drivedbBranch}/smartmontools/drivedb.h?format=raw";
-    sha256 = "sha256-/U3ym9kTG7W+JZxjxORhSV/neJ/hvVEX1hi083UB1K4=";
+    sha256 = "sha256-DndzUHpZex3F9WXYq+kNDWvkLNc1OZX3KR0mby5cKbA=";
     name = "smartmontools-drivedb.h";
   };
   scriptPath = lib.makeBinPath (
@@ -29,11 +29,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "smartmontools";
-  version = "7.4";
+  version = "7.5";
 
   src = fetchurl {
     url = "mirror://sourceforge/smartmontools/${pname}-${version}.tar.gz";
-    hash = "sha256-6aYfZB/5bKlTGe37F5SM0pfQzTNCc2ssScmdRxb7mT0=";
+    hash = "sha256-aQuDyjMTeNqeoNnWEAjEsi3eOROHubutfyk4fyWV924=";
   };
 
   patches = [
