From: "Xaver Himmelsbach" <xaver.himmelsbach@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] spotify-backup: init at 0.0.0-unstable-2023-02-24
Date: Tue, 05 Mar 2024 00:47:06 +0000
Message-ID: <293368.patch.99ce27add006@nixpkgs.nixlore.dev>
In-Reply-To: <293368@nixpkgs.nixlore.dev>
References: <293368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293368/commits/99ce27add0065510cf36d6a948403310dd8eb24b
X-GitHub-Login: xaverhimmelsbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/backup/spotify-backup/default.nix | 39 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +
 2 files changed, 41 insertions(+)
 create mode 100644 pkgs/tools/backup/spotify-backup/default.nix

diff --git a/pkgs/tools/backup/spotify-backup/default.nix b/pkgs/tools/backup/spotify-backup/default.nix
new file mode 100644
index 000000000000..5fa94779dd6c
--- /dev/null
+++ b/pkgs/tools/backup/spotify-backup/default.nix
@@ -0,0 +1,39 @@
+{ lib
+, fetchFromGitHub
+, python3
+}:
+
+python3.pkgs.buildPythonPackage {
+  pname = "spotify-backup";
+  version = "0.0.0-unstable-2023-02-24";
+
+  src = fetchFromGitHub {
+    owner = "caseychu";
+    repo = "spotify-backup";
+    rev = "0ccf12c9c7a399c6a08a38366ee02151ea04369b";
+    hash = "sha256-+z9IWgtc71GPPLDqNU4PXFDyD5Dczp3Bbrwzy/DaIts=";
+  };
+
+  preBuild = ''
+    cat > setup.py << EOF
+from setuptools import setup
+
+setup(
+  scripts=[
+    'spotify-backup.py',
+  ],
+)
+EOF'';
+
+  postInstall = ''
+    mv -v $out/bin/spotify-backup.py $out/bin/spotify-backup
+  '';
+
+  # meta.mainProgram = "spotify-backup";
+  meta = with lib; {
+    description = "A Python script that exports all of your Spotify playlists";
+    homepage = "https://github.com/caseychu/spotify-backup";
+    license = licenses.mit;
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10d038e90c1f..0502dde7e7c4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32279,6 +32279,8 @@ with pkgs;
 
   spot = callPackage ../applications/audio/spot { };
 
+  spotify-backup = callPackage ../tools/backup/spotify-backup { };
+
   spotify-cli-linux = callPackage ../applications/audio/spotify-cli-linux { };
 
   spotifyd = callPackage ../applications/audio/spotifyd {
