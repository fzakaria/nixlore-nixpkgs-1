From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] windowmaker.dockapps.AlsaMixer-app: init
Date: Tue, 20 Aug 2024 01:10:54 +0000
Message-ID: <335961.patch.230a509633b0@nixpkgs.nixlore.dev>
In-Reply-To: <335961@nixpkgs.nixlore.dev>
References: <335961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335961/commits/230a509633b04c597ba88651c522875b048399a5
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dockapps/AlsaMixer-app/package.nix        | 51 +++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app/package.nix

diff --git a/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app/package.nix b/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app/package.nix
new file mode 100644
index 000000000000..b983ce8b27f3
--- /dev/null
+++ b/pkgs/by-name/wi/windowmaker/dockapps/AlsaMixer-app/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  alsa-lib,
+  libX11,
+  libXext,
+  libXpm,
+  pkg-config,
+  stdenv,
+  windowmaker,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "AlsaMixer.app";
+  inherit (windowmaker.dockapps.dockapps-sources) version;
+
+  src = windowmaker.dockapps.dockapps-sources;
+
+  sourceRoot = "${finalAttrs.src.name}/AlsaMixer.app";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    alsa-lib
+    libX11
+    libXpm
+    libXext
+  ];
+
+  hardeningDisable = [ "fortify" ];
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D -t ${placeholder "out"}/bin/ AlsaMixer.app
+    pushd ${placeholder "out"}/bin
+    ln -s AlsaMixer.app AlsaMixer
+    popd
+
+    runHook postInstall
+  '';
+
+  meta = {
+    homepage = "https://www.dockapps.net/alsamixerapp";
+    description = "Alsa mixer application for Windowmaker";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "AlsaMixer";
+    inherit (windowmaker.meta) maintainers platforms;
+  };
+})
