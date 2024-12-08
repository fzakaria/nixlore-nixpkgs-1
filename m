From: "Orivej Desh" <orivej@gmx.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] muse-sounds-manager: 1.1.0.587 -> 2.0.3.659
Date: Sun, 08 Dec 2024 21:42:27 +0000
Message-ID: <363378.patch.b9f78d56c3cf@nixpkgs.nixlore.dev>
In-Reply-To: <363378@nixpkgs.nixlore.dev>
References: <363378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363378/commits/b9f78d56c3cfc5966f25dbcdecc4f233c7fdf549
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mu/muse-sounds-manager/package.nix        | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 8466c767eda1..7b269ac72282 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -13,28 +13,27 @@
   libXrandr,
   libICE,
   libSM,
+  libglvnd,
   openssl,
 }:
 
 stdenv.mkDerivation rec {
   pname = "muse-sounds-manager";
-  version = "1.1.0.587";
+  version = "2.0.3.659";
 
   # Use web.archive.org since upstream does not provide a stable (versioned) URL.
   # To see if there are new versions on the Web Archive, visit
-  # http://web.archive.org/cdx/search/cdx?url=https://muse-cdn.com/Muse_Sounds_Manager_Beta.deb
+  # http://web.archive.org/cdx/search/cdx?url=https://muse-cdn.com/Muse_Sounds_Manager_x64.tar.gz
   # then replace the date in the URL below with date when the SHA1
-  # changes (currently A3NX3WHFZWXCHZVME2ABUL2VRENTWOD5) and replace
-  # the version above with the version in the .deb metadata (or in the
-  # settings of muse-sounds-manager).
+  # changes (currently D7XUTZISBSZLTPDZISV4E62Q2HVYFQAX) and replace
+  # the version above with the version in the settings of muse-sounds-manager.
   src = fetchurl {
-    url = "https://web.archive.org/web/20240826143936/https://muse-cdn.com/Muse_Sounds_Manager_Beta.deb";
-    hash = "sha256-wzZAIjme1cv8+jMLiKT7kUQvCb+UhsvOnLDV4hCL3hw=";
+    url = "https://web.archive.org/web/20241208182810/https://muse-cdn.com/Muse_Sounds_Manager_x64.tar.gz";
+    hash = "sha256-tZhmFYEKc86/H/IBqpnnT2e7Vvn42BSTD95zqpO9aC4=";
   };
 
   nativeBuildInputs = [
     autoPatchelfHook
-    dpkg
   ];
 
   buildInputs = [
@@ -51,17 +50,18 @@ stdenv.mkDerivation rec {
     libXrandr
     libICE
     libSM
+    libglvnd
     openssl
   ];
 
-  unpackPhase = "dpkg -x $src .";
-
   installPhase = ''
     runHook preInstall
 
-    mkdir -p $out
-    mv usr/* opt $out/
-    substituteInPlace $out/bin/muse-sounds-manager --replace-fail /opt/ $out/opt/
+    mkdir -p $out/opt $out/bin $out/share/applications
+    mv bin $out/opt/muse-sounds-manager
+    ln -s $out/opt/muse-sounds-manager/muse-sounds-manager $out/bin/
+    mv res/icons $out/share/
+    mv res/muse-sounds-manager.desktop $out/share/applications/
 
     runHook postInstall
   '';
