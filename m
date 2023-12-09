From: "yamamech" <30635996+yamamech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] flight-core: init at 2.14.8
Date: Sat, 09 Dec 2023 22:49:42 +0000
Message-ID: <273214.patch.861fc7520b89@nixpkgs.nixlore.dev>
In-Reply-To: <273214@nixpkgs.nixlore.dev>
References: <273214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273214/commits/861fc7520b890e6cf3b5cf7bbb9b0ad34f5f60e4
X-GitHub-Login: mitsuruu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix    |  6 ++++++
 pkgs/games/flight-core/default.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix    |  2 ++
 3 files changed, 38 insertions(+)
 create mode 100644 pkgs/games/flight-core/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b22356e713c7..25ecf83fa603 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20020,6 +20020,12 @@
     githubId = 973709;
     name = "Jairo Llopis";
   };
+  yamamech = {
+    email = "yama@yamamech.sh";
+    github = "yamamech";
+    githubId = 30635996;
+    name = "Tsumugchi";
+  };
   yana = {
     email = "yana@riseup.net";
     github = "yanalunaterra";
diff --git a/pkgs/games/flight-core/default.nix b/pkgs/games/flight-core/default.nix
new file mode 100644
index 000000000000..4583032539dc
--- /dev/null
+++ b/pkgs/games/flight-core/default.nix
@@ -0,0 +1,30 @@
+{ lib, fetchurl, appimageTools }:
+let
+  pname = "flight-core";
+  version = "2.14.8";
+  name = "${pname}_${version}";
+  src = fetchurl {
+    url = "https://github.com/R2NorthstarTools/FlightCore/releases/download/v${version}/${name}_amd64.AppImage";
+    hash = "sha256-8POfWOCisd6aURwup8uSFXZV6etV5eTMx0Iw748LQ4c=";
+  };
+  appimageContents = appimageTools.extractType2 { inherit name src; };
+in
+appimageTools.wrapType2 {
+  inherit name src;
+  extraPkgs = pkgs: with pkgs; [ libthai pango ];
+
+  extraInstallCommands = ''
+    mv $out/bin/${name} $out/bin/${pname}
+    install -m 444 -D ${appimageContents}/flight-core.desktop -t $out/share/applications
+    cp -r ${appimageContents}/usr/share/icons $out/share
+  '';
+
+  meta = with lib; {
+    description = "Installer/Updater/Launcher for Northstar";
+    homepage = "https://github.com/R2NorthstarTools/FlightCore";
+    license = licenses.mit;
+    maintainers = with maintainers; [ yamamech ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "flight-core";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c72fc1749793..8b15a9a87198 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -37765,6 +37765,8 @@ with pkgs;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
   };
 
+  flight-core = callPackage ../games/flight-core { };
+
   fltrator = callPackage ../games/fltrator {
     fltk = fltk-minimal;
   };
