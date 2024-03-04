From: "Stefan Paul Noack" <stefan@noack.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tlclient: update to 4.16.0, fix desktop item categories syntax
Date: Mon, 04 Mar 2024 04:50:44 +0000
Message-ID: <293173.patch.45b62c22ea46@nixpkgs.nixlore.dev>
In-Reply-To: <293173@nixpkgs.nixlore.dev>
References: <293173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293173/commits/45b62c22ea46e9c6c2b4f28b1ee8e5e13e6355db
X-GitHub-Login: Noah1989
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/tlclient/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
index 8afe6497bf99..d8e634b37e05 100644
--- a/pkgs/applications/networking/remote/tlclient/default.nix
+++ b/pkgs/applications/networking/remote/tlclient/default.nix
@@ -17,12 +17,12 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "tlclient";
-  version = "4.13.0-2172";
+  version = "4.16.0-3389";
 
   src = fetchurl {
     # x86_64 arch tarball
     url = "https://www.cendio.com/downloads/clients/tl-${version}-client-linux-dynamic-x86_64.tar.gz";
-    sha256 = "1mpigdd3abcypwjiwql2lrvpw3r6074czsxyanndnvfzy7xhc8ac";
+    sha256 = "ea3a92186cbaf71cc4ab692b3baeadd94b3836242e58705a38fe3683f4f18691";
   };
 
   nativeBuildInputs = [ autoPatchelfHook copyDesktopItems ];
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
       icon = "tlclient";
       comment = meta.description;
       type = "Application";
-      categories = "Network;RemoteAccess;";
+      categories = [ "Network" "RemoteAccess" ];
     })
   ];
 
