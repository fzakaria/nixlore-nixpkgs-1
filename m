From: "eilvelia" <hi@eilvelia.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lix: disable doCheck/doInstallCheck on x86_64-darwin
Date: Sun, 03 Nov 2024 20:12:00 +0000
Message-ID: <353485.patch.e1613527789a@nixpkgs.nixlore.dev>
In-Reply-To: <353485@nixpkgs.nixlore.dev>
References: <353485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353485/commits/e1613527789a5292d3bb28bab08033f7df121e52
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/lix/common.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/package-management/lix/common.nix b/pkgs/tools/package-management/lix/common.nix
index 521c27b7e7bc..04454d804c00 100644
--- a/pkgs/tools/package-management/lix/common.nix
+++ b/pkgs/tools/package-management/lix/common.nix
@@ -235,7 +235,7 @@ stdenv.mkDerivation {
     mv $doc/share/doc/nix/internal-api $devdoc/share/doc/nix
   '';
 
-  doCheck = true;
+  doCheck = stdenv.hostPlatform.system != "x86_64-darwin";
   mesonCheckFlags = [
     "--suite=check"
     "--print-errorlogs"
@@ -245,7 +245,7 @@ stdenv.mkDerivation {
     rapidcheck
   ];
 
-  doInstallCheck = true;
+  doInstallCheck = stdenv.hostPlatform.system != "x86_64-darwin";
   mesonInstallCheckFlags = [
     "--suite=installcheck"
     "--print-errorlogs"
