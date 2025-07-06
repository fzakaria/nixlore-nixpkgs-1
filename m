From: "Robert James Hernandez" <rob@sarcasticadmin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] js8call: rec to finalAttrs
Date: Sun, 06 Jul 2025 17:30:23 +0000
Message-ID: <422981.patch.f89abe38ad47@nixpkgs.nixlore.dev>
In-Reply-To: <422981@nixpkgs.nixlore.dev>
References: <422981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422981/commits/f89abe38ad4799b16ec5faa6d8d3b1110d2a48a6
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/js8call/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/radio/js8call/default.nix b/pkgs/applications/radio/js8call/default.nix
index 3b4e247e3609..de988df10b67 100644
--- a/pkgs/applications/radio/js8call/default.nix
+++ b/pkgs/applications/radio/js8call/default.nix
@@ -15,14 +15,14 @@
   qtserialport,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "js8call";
   version = "2.2.0";
 
   src = fetchFromBitbucket {
     owner = "widefido";
-    repo = pname;
-    rev = "v${version}-ga";
+    repo = "js8call";
+    rev = "v${finalAttrs.version}-ga";
     sha256 = "sha256-mFPhiAAibCiAkLrysAmIQalVCGd9ips2lqbAsowYprY=";
   };
 
@@ -63,4 +63,4 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [ melling ];
   };
-}
+})
