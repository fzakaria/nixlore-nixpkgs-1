From: "Max Niederman" <max@maxniederman.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] advantagescope: init at 3.2.0
Date: Sat, 09 Mar 2024 06:16:29 +0000
Message-ID: <294440.patch.7703fcfa5fb3@nixpkgs.nixlore.dev>
In-Reply-To: <294440@nixpkgs.nixlore.dev>
References: <294440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294440/commits/7703fcfa5fb3e2474fb85c7edff149dc52895b88
X-GitHub-Login: max-niederman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/advantagescope/package.nix | 50 ++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ad/advantagescope/package.nix

diff --git a/pkgs/by-name/ad/advantagescope/package.nix b/pkgs/by-name/ad/advantagescope/package.nix
new file mode 100644
index 000000000000..c2fb96f98a62
--- /dev/null
+++ b/pkgs/by-name/ad/advantagescope/package.nix
@@ -0,0 +1,50 @@
+{ lib, stdenv, fetchurl, appimageTools, makeDesktopItem }:
+
+let
+  pname = "advantagescope";
+  version = "3.2.0";
+
+  desktopItem = makeDesktopItem {
+    type = "Application";
+    name = "AdvantageScope";
+    desktopName = "AdvantageScope";
+    comment = "Robot telemetry viewer for FIRST Robotics Competition teams";
+    icon = "advantagescope";
+    exec = "advantagescope %u";
+  };
+
+  icon = fetchurl {
+    url = "https://raw.githubusercontent.com/Mechanical-Advantage/AdvantageScope/v${version}/icons/window-icon.png";
+    hash = "sha256-gqcCqthqM2g4sylg9zictKwRggbaALQk9ln/NaFHxdY=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version;
+
+  src = {
+    x86_64-linux = fetchurl {
+      url = "https://github.com/Mechanical-Advantage/AdvantageScope/releases/download/v${version}/advantagescope-linux-x64-v${version}.AppImage";
+      hash = "sha256-VLHcJVRYdAf1TEGmKvSJKauJwnUvHNG67WhX1rj8rKk=";
+    };
+
+    aarch64-linux = fetchurl {
+      url = "https://github.com/Mechanical-Advantage/AdvantageScope/releases/download/v${version}/advantagescope-linux-arm64-v${version}.AppImage";
+      hash = "sha256-FAhJr8PFDhkR03WWT/FvIAJhrnR2tcBWCv8NqrPL7oM=";
+    };
+  }.${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
+
+  extraInstallCommands = ''
+    mv $out/bin/${pname}-${version} $out/bin/${pname}
+    install -D "${desktopItem}/share/applications/"* -t $out/share/applications/
+    install -D ${icon} $out/share/pixmaps/advantagescope.png
+  '';
+
+  meta = with lib; {
+    description = "Robot telemetry viewer for FIRST Robotics Competition teams";
+    homepage = "https://github.com/Mechanical-Advantage/AdvantageScope";
+    license = licenses.mit;
+    mainProgram = "advantagescope";
+    platforms = [ "x86_64-linux" "aarch64-linux" ];
+    maintainers = with maintainers; [ max-niederman ];
+  };
+}
