From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] power-profiles-daemon: use finalAttrs
Date: Tue, 03 Sep 2024 13:05:40 +0000
Message-ID: <339242.patch.122e267f17be@nixpkgs.nixlore.dev>
In-Reply-To: <339242@nixpkgs.nixlore.dev>
References: <339242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339242/commits/122e267f17bed0da20ecbd9767cad29521987ae9
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/power-profiles-daemon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/power-profiles-daemon/package.nix b/pkgs/by-name/po/power-profiles-daemon/package.nix
index 0a4c7f67560c..cee6fa727890 100644
--- a/pkgs/by-name/po/power-profiles-daemon/package.nix
+++ b/pkgs/by-name/po/power-profiles-daemon/package.nix
@@ -26,7 +26,7 @@
   nixosTests,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "power-profiles-daemon";
   version = "0.22";
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     domain = "gitlab.freedesktop.org";
     owner = "upower";
     repo = "power-profiles-daemon";
-    rev = version;
+    rev = finalAttrs.version;
     sha256 = "sha256-NzaneS/Za73HSK2abBZNmP+ZPbhIG+JXfBTPHm2vBeU=";
   };
 
@@ -141,4 +141,4 @@ stdenv.mkDerivation rec {
       lyndeno
     ];
   };
-}
+})
