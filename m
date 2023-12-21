From: "PassiveLemon" <lemonl3mn@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onthespot: init at 0.5
Date: Thu, 21 Dec 2023 04:15:10 +0000
Message-ID: <275767.patch.cdefc4fa95c8@nixpkgs.nixlore.dev>
In-Reply-To: <275767@nixpkgs.nixlore.dev>
References: <275767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275767/commits/cdefc4fa95c805c5a6a6108fe719d98fd78caa36
X-GitHub-Login: PassiveLemon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/onthespot/default.nix | 89 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/applications/audio/onthespot/default.nix

diff --git a/pkgs/applications/audio/onthespot/default.nix b/pkgs/applications/audio/onthespot/default.nix
new file mode 100644
index 000000000000..aff27417867a
--- /dev/null
+++ b/pkgs/applications/audio/onthespot/default.nix
@@ -0,0 +1,89 @@
+{ lib,
+  buildPythonApplication,
+  fetchFromGitHub,
+  symlinkJoin,
+  makeWrapper,
+  qt5,
+  setuptools,
+  certifi,
+  charset-normalizer,
+  defusedxml,
+  ffmpeg,
+  idna,
+  ifaddr,
+  librespot,
+  music-tag,
+  mutagen,
+  packaging,
+  pillow,
+  protobuf,
+  pycryptodomex,
+  pyogg,
+  pyqt5,
+  pyqt5_sip,
+  pyxdg,
+  requests,
+  show-in-file-manager,
+  urllib3,
+  websocket-client,
+  zeroconf,
+}:
+buildPythonApplication rec {
+  pname = "onthespot";
+  version = "0.5";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "casualsnek";
+    repo = "onthespot";
+    rev = "v${version}";
+    hash = "sha256-VaJBNsT7uNOGY43GnzhUqDQNiPoFZcc2UaIfOKgkufg=";
+  };
+
+  nativeBuildInputs = [
+    qt5.wrapQtAppsHook
+    setuptools
+  ];
+  propagatedBuildInputs = [
+    qt5.wrapQtAppsHook
+    certifi
+    charset-normalizer
+    defusedxml
+    idna
+    ifaddr
+    librespot
+    music-tag
+    mutagen
+    packaging
+    pillow
+    protobuf
+    pycryptodomex
+    pyogg
+    pyqt5
+    pyqt5_sip
+    pyxdg
+    requests
+    show-in-file-manager
+    urllib3
+    websocket-client
+    zeroconf
+  ];
+
+  makeWrapperArgs = [
+    "\${qtWrapperArgs[@]}"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/onthespot_gui \
+      --prefix PATH : ${lib.makeBinPath [ ffmpeg ]}
+  '';
+
+  meta = with lib; {
+    description = "qt based music downloader written in python";
+    homepage = "https://github.com/casualsnek/onthespot";
+    license = licenses.gpl2Only;
+    mainProgram = "onthespot_gui";
+    maintainers = with maintainers; [ passivelemon ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f9ccb48c3e35..e110b341ff28 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -42125,4 +42125,6 @@ with pkgs;
   insulator2 = callPackage ../applications/misc/insulator2 {};
 
   animdl = python3Packages.callPackage ../applications/video/animdl { };
+
+  onthespot = python3Packages.callPackage ../applications/audio/onthespot { };
 }
