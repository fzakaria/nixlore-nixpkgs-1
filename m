From: "Claudio Catterina" <ccatterina@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] plasmusic-toolbar: init at 1.1.0
Date: Sat, 20 Apr 2024 12:01:29 +0000
Message-ID: <305534.patch.c6a083b70441@nixpkgs.nixlore.dev>
In-Reply-To: <305534@nixpkgs.nixlore.dev>
References: <305534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305534/commits/c6a083b70441845c9bfd26283a834fdcc3dcb29c
X-GitHub-Login: ccatterina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plasmusic-toolbar/package.nix | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/pl/plasmusic-toolbar/package.nix

diff --git a/pkgs/by-name/pl/plasmusic-toolbar/package.nix b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
new file mode 100644
index 000000000000..7294ed266fe5
--- /dev/null
+++ b/pkgs/by-name/pl/plasmusic-toolbar/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchFromGitHub, kdePackages }:
+
+stdenv.mkDerivation rec {
+  pname = "plasmusic-toolbar";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "ccatterina";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-BSVVEtodPKvtX7HGpgxAIq03BHhj5NmLZGDMqMQLjR8=";
+  };
+
+  dontBuild = true;
+  nativeBuildInputs = [ kdePackages.kpackage ];
+
+  installPhase = ''
+    runHook preInstall
+
+    kpackagetool6 -i src -p $out/share/plasma/plasmoids/
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "KDE Plasma widget that shows currently playing song information and provide playback controls";
+    homepage = "https://github.com/ccatterina/plasmusic-toolbar";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ ccatterina ];
+    platforms = platforms.linux;
+  };
+}
