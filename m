From: "Alexander Nortung" <alex_nortung@live.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tdarr-node: init at 2.26.01
Date: Wed, 25 Sep 2024 20:47:19 +0000
Message-ID: <344525.patch.50c49b970edf@nixpkgs.nixlore.dev>
In-Reply-To: <344525@nixpkgs.nixlore.dev>
References: <344525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344525/commits/50c49b970edf74147a86d83de98bc460ed371f57
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/tdarr/node.nix     | 58 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/servers/tdarr/node.nix

diff --git a/pkgs/servers/tdarr/node.nix b/pkgs/servers/tdarr/node.nix
new file mode 100644
index 000000000000..5a6658858a5a
--- /dev/null
+++ b/pkgs/servers/tdarr/node.nix
@@ -0,0 +1,58 @@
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
+let
+  binName = "Tdarr_Node";
+in
+stdenv.mkDerivation rec {
+  pname = "tdarr-node";
+  version = "2.26.01";
+  src = fetchurl {
+    # Urls can be found here https://storage.tdarr.io/versions.json
+    url = "https://storage.tdarr.io/versions/${version}/linux_x64/Tdarr_Node.zip";
+    sha256 = "sha256-GAcK5g2fh9B6ZI8fYtLjWC0PntX5lOukUO04PGqxLzw=";
+  };
+
+  buildInputs = [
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
+  installPhase = ''
+    mkdir -p $out
+    cp -r ./ $out
+    mkdir $out/bin
+    makeBinaryWrapper $out/${binName} $out/bin/${binName} \
+      --set ffmpegPath ${ffmpeg}/bin/ffmpeg \
+      --set handbrakePath ${handbrake}/bin/HandBrakeCLI \
+      --set mkvpropeditPath ${mkvtoolnix}/bin/mkvpropedit \
+      --set ffprobePath ${ffmpeg}/bin/ffprobe
+  '';
+
+  meta = with lib; {
+    mainProgram = binName;
+    description = "Distributed transcode automation";
+    homepage = "https://tdarr.io";
+    license = licenses.unfree; # TODO: figure out if license is redistributable
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c3110fe2911..747eb62b9e09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24506,6 +24506,8 @@ with pkgs;
 
   prosody-filer = callPackage ../servers/xmpp/prosody-filer { };
 
+  tdarr-node = callPackage ../servers/tdarr/node.nix { };
+
   tdarr-server = callPackage ../servers/tdarr/server.nix { };
 
   biboumi = callPackage ../servers/xmpp/biboumi { };
