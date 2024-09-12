From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pokemmo-installer: init at 1.4.8
Date: Thu, 12 Sep 2024 14:26:52 +0000
Message-ID: <341389.patch.e2594868c9e5@nixpkgs.nixlore.dev>
In-Reply-To: <341389@nixpkgs.nixlore.dev>
References: <341389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341389/commits/e2594868c9e5a0c5dc54545388d7d3467df36d1a
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pokemmo-installer/package.nix | 73 +++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/po/pokemmo-installer/package.nix

diff --git a/pkgs/by-name/po/pokemmo-installer/package.nix b/pkgs/by-name/po/pokemmo-installer/package.nix
new file mode 100644
index 000000000000..a4adf5a8eba1
--- /dev/null
+++ b/pkgs/by-name/po/pokemmo-installer/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  makeWrapper,
+  coreutils,
+  findutils,
+  gnugrep,
+  jre,
+  openssl,
+  util-linux,
+  wget,
+  which,
+  zenity,
+  libGL,
+  libpulseaudio,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pokemmo-installer";
+  version = "1.4.8";
+
+  src = fetchFromGitLab {
+    owner = "coringao";
+    repo = "pokemmo-installer";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-uSbnXBpkeGM9X6DU7AikT7hG/emu67PXuGdm6xfB8To=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installFlags = [
+    "PREFIX=${placeholder "out"}"
+
+    # BINDIR defaults to $(PREFIX)/games
+    "BINDIR=${placeholder "out"}/bin"
+  ];
+
+  postFixup = ''
+    wrapProgram "$out/bin/pokemmo-installer" \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          coreutils
+          findutils
+          gnugrep
+          jre
+          openssl
+          util-linux
+          wget
+          which
+          zenity
+        ]
+      } \
+      --prefix LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          libGL
+          libpulseaudio
+        ]
+      }
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = with lib; {
+    description = "Installer and Launcher for the PokeMMO emulator";
+    homepage = "https://pokemmo.eu";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [ kira-bruneau ];
+    platforms = platforms.linux;
+    mainProgram = "pokemmo-installer";
+  };
+})
