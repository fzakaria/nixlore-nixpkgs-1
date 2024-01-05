From: "CryoMyst" <CryoMyst@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add pyfa as a new package using appimage at 2.57.3
Date: Fri, 05 Jan 2024 03:59:25 +0000
Message-ID: <278832.patch.dad8124d8e7b@nixpkgs.nixlore.dev>
In-Reply-To: <278832@nixpkgs.nixlore.dev>
References: <278832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278832/commits/dad8124d8e7b1cae3681274fe9b44f7d5ae751a0
X-GitHub-Login: CryoMyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran nixpkgs-fmt
---
 pkgs/games/pyfa/default.nix     | 45 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/games/pyfa/default.nix

diff --git a/pkgs/games/pyfa/default.nix b/pkgs/games/pyfa/default.nix
new file mode 100644
index 000000000000..de1cc3006d01
--- /dev/null
+++ b/pkgs/games/pyfa/default.nix
@@ -0,0 +1,45 @@
+{ lib, appimageTools, fetchurl }:
+let
+  pname = "pyfa";
+  version = "2.57.3";
+
+  src = fetchurl {
+    url = "https://github.com/pyfa-org/Pyfa/releases/download/v${version}/pyfa-v${version}-linux.AppImage";
+    sha256 = "sha256-IS+yYYn+aRh8QxCMmlQjV1ysR1rSmPgRSa+2+gKtw5c=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extractType2 { inherit pname version src; };
+    in
+    ''
+      # Remove version from entrypoint
+      mv $out/bin/pyfa-"${version}" $out/bin/pyfa
+
+      # Install .desktop files
+      install -Dm444 ${appimageContents}/pyfa.desktop -t $out/share/applications
+      install -Dm444 ${appimageContents}/pyfa.png -t $out/share/pixmaps
+      substituteInPlace $out/share/applications/pyfa.desktop \
+        --replace 'Exec=usr/bin/python3.11' 'Exec=pyfa'
+    '';
+
+  extraPkgs = pkgs: with pkgs; [
+    libnotify
+    pcre2
+  ];
+
+  meta = with lib; {
+    description = "Python fitting assistant, cross-platform fitting tool for EVE Online ";
+    homepage = "https://github.com/pyfa-org/Pyfa";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      CryoMyst
+    ];
+    platforms = [
+      "x86_64-linux"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a7a4474b608f..160a6b1560ec 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -34666,6 +34666,8 @@ with pkgs;
 
   purpur = callPackage ../games/purpur { };
 
+  pyfa = callPackage ../games/pyfa { };
+
   pikopixel = callPackage ../applications/graphics/pikopixel { };
 
   pithos = callPackage ../applications/audio/pithos {
