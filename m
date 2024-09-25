From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tdarr-server: init at 2.26.01
Date: Wed, 25 Sep 2024 20:47:18 +0000
Message-ID: <344525.patch.ca8e613ebee4@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525/commits/ca8e613ebee4ccaba3b459f90d218858c174f017
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tdarr/server.nix   | 69 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/servers/tdarr/server.nix

diff --git a/pkgs/servers/tdarr/server.nix b/pkgs/servers/tdarr/server.nix
new file mode 100644
index 000000000000..5836f7ee0dfb
--- /dev/null
+++ b/pkgs/servers/tdarr/server.nix
@@ -0,0 +1,69 @@
+{ stdenv
+, lib
+, makeBinaryWrapper
+, fetchurl
+, unzip
+, ffmpeg
+, mkvtoolnix
+, tesseract
+, handbrake
+}:
+
+stdenv.mkDerivation rec {
+  pname = "tdarr-server";
+  version = "2.26.01";
+  src = fetchurl {
+    # Urls can be found here https://storage.tdarr.io/versions.json
+    url = "https://storage.tdarr.io/versions/${version}/linux_x64/Tdarr_Server.zip";
+    sha256 = "sha256-jIPPss22aCFydWcBE30IXBc6zDsOzc27nm4StOd4VCE=";
+  };
+
+  buildInputs = [
+    tesseract
+  ];
+
+  nativeBuildInputs = [
+    unzip
+    makeBinaryWrapper
+  ];
+
+  unpackPhase = ''
+    unzip $src
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  patchPhase = ''
+    # Remove bundled ffmpeg, since we will be using the one from nixpkgs
+    rm -rf ./node_modules/ffmpeg-static/ffmpeg
+    # rm -rf ./node_modules/@ffprobe-installer/linux-x64/ffprobe
+  '';
+
+  installPhase =
+    let
+      binName = "Tdarr_Server";
+      trayBinName = "Tdarr_Server_Tray";
+    in
+    ''
+      mkdir -p $out
+      cp -r ./ $out
+      mkdir $out/bin
+      # ln -s $out/${binName} $out/bin/${binName}
+      makeBinaryWrapper $out/${binName} $out/bin/${binName} \
+        --set ffmpegPath ${ffmpeg}/bin/ffmpeg \
+        --set handbrakePath ${handbrake}/bin/HandBrakeCLI \
+        --set mkvpropeditPath ${mkvtoolnix}/bin/mkvpropedit \
+        --set ffprobePath ${ffmpeg}/bin/ffprobe
+      # ln -s $out/${trayBinName} $out/bin/${trayBinName}
+    '';
+
+  meta = with lib; {
+    mainProgram = "Tdarr_Server";
+    description = "Distributed transcode automation";
+    homepage = "https://tdarr.io";
+    license = licenses.unfree; # TODO: figure out if license is redistributable
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bca02a560764..9c3110fe2911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24506,6 +24506,8 @@ with pkgs;
 
   prosody-filer = callPackage ../servers/xmpp/prosody-filer { };
 
+  tdarr-server = callPackage ../servers/tdarr/server.nix { };
+
   biboumi = callPackage ../servers/xmpp/biboumi { };
 
   elasticmq-server-bin = callPackage ../servers/elasticmq-server-bin {
