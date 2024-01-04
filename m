From: "Stuart MacDonald" <stuart.macd@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] keybase-gui: update to 6.2.4
Date: Thu, 04 Jan 2024 23:05:33 +0000
Message-ID: <278795.patch.abc136911282@nixpkgs.nixlore.dev>
In-Reply-To: <278795@nixpkgs.nixlore.dev>
References: <278795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278795/commits/abc1369112823b8c6671aebb6c497d032586fe68
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/keybase/gui.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 8541b02d583e..cf3d4bbee0c8 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -5,15 +5,18 @@
 
 let
   versionSuffix = "20240101011938.ae7e4a1c15";
+
 in
 
 stdenv.mkDerivation rec {
   pname = "keybase-gui";
-  version = "6.2.4"; # Find latest version and versionSuffix from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+  version = "6.2.4"; # Find latest version from https://prerelease.keybase.io/deb/dists/stable/main/binary-amd64/Packages
+  
 
   src = fetchurl {
     url = "https://s3.amazonaws.com/prerelease.keybase.io/linux_binaries/deb/keybase_${version + "-" + versionSuffix}_amd64.deb";
-    hash = "sha256-XyGb9F83z8+OSjxOaO5k+h2qIY78ofS/ZfTXki54E5Q=";
+    # hash = "sha256-X3BJksdddTdxeUqVjzcq3cDRGRqmaYE7Z+eXtHoqbkg=";
+    hash = "5f219bf45f37cfcf8e4a3c4e68ee64fa1daa218efca1f4bf65f4d7922e781394";
   };
 
   nativeBuildInputs = [
@@ -114,4 +117,4 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.bsd3;
   };
-}
+}
\ No newline at end of file
