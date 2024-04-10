From: "ByteSudoer" <ByteSudoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adventure-games-studio: init at 3.6.1.23
Date: Wed, 10 Apr 2024 18:41:53 +0000
Message-ID: <303177.patch.fe63779ae2b0@nixpkgs.nixlore.dev>
In-Reply-To: <303177@nixpkgs.nixlore.dev>
References: <303177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303177/commits/fe63779ae2b0a983fa0bb3a73417ac8de5eeea65
X-GitHub-Login: ByteSudoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ad/adventure-games-studio/package.nix     | 61 +++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ad/adventure-games-studio/package.nix

diff --git a/pkgs/by-name/ad/adventure-games-studio/package.nix b/pkgs/by-name/ad/adventure-games-studio/package.nix
new file mode 100644
index 000000000000..fa8db2d67d1e
--- /dev/null
+++ b/pkgs/by-name/ad/adventure-games-studio/package.nix
@@ -0,0 +1,61 @@
+{ lib
+, fetchurl
+, stdenv
+
+, autoPatchelfHook
+, makeWrapper
+, dpkg
+
+, libogg
+, libtheora
+, libvorbis
+, SDL2
+, SDL2_sound
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ags3";
+  version = "3.6.1.23";
+
+  src = fetchurl {
+    url = "https://github.com/adventuregamestudio/ags/releases/download/v3.6.1.23/ags_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-dWL9V+mS5hxpF+QIWbiI+uBEwSOTc63gNN4JJ9F6ApM=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    autoPatchelfHook
+    dpkg
+  ];
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    libogg
+    libtheora
+    libvorbis
+    SDL2
+    SDL2_sound
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/{bin,share}
+    cp usr/bin/ags $out/bin/ags3
+    cp -r usr/share $out/share
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    homepage = "https://www.adventuregamestudio.co.uk/";
+    description = "Adventure Game Studio engine (version 3) meant for running adventure games.";
+    license = licenses.artistic2;
+    maintainers = with maintainers; [ ByteSudoer ];
+    platforms = platforms.unix;
+    mainProgram = "ags3";
+  };
+})
