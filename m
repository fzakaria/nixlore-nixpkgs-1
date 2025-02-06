From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spatialite_tools: fix build
Date: Thu, 06 Feb 2025 08:27:00 +0000
Message-ID: <379785.patch.dc9a868cc144@nixpkgs.nixlore.dev>
In-Reply-To: <379785@nixpkgs.nixlore.dev>
References: <379785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379785/commits/dc9a868cc1444e953336af188bff8a5fe180883d
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <33058747+GaetanLepage@users.noreply.github.com>
---
 pkgs/by-name/sp/spatialite_tools/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/sp/spatialite_tools/package.nix b/pkgs/by-name/sp/spatialite_tools/package.nix
index ab23d29b8416..03deae8f639c 100644
--- a/pkgs/by-name/sp/spatialite_tools/package.nix
+++ b/pkgs/by-name/sp/spatialite_tools/package.nix
@@ -43,6 +43,13 @@ stdenv.mkDerivation rec {
     sqlite
   ];
 
+  env = {
+    NIX_LDFLAGS = toString [
+      "-lxml2"
+      (lib.optionalString stdenv.hostPlatform.isDarwin "-liconv")
+    ];
+  };
+
   enableParallelBuilding = true;
 
   passthru.tests.version = testers.testVersion {
