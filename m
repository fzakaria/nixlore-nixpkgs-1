From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grimripper: init at 3.0.2
Date: Tue, 22 Oct 2024 10:34:56 +0000
Message-ID: <350452.patch.7bed071f472a@nixpkgs.nixlore.dev>
In-Reply-To: <350452@nixpkgs.nixlore.dev>
References: <350452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350452/commits/7bed071f472a0c9d640f033ae26c41c3fc5bb23f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grimripper/package.nix | 73 ++++++++++++++++++++++++++
 1 file changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/gr/grimripper/package.nix

diff --git a/pkgs/by-name/gr/grimripper/package.nix b/pkgs/by-name/gr/grimripper/package.nix
new file mode 100644
index 000000000000..5ecc704eeedb
--- /dev/null
+++ b/pkgs/by-name/gr/grimripper/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  libcddb,
+  cdparanoia,
+  vorbis-tools,
+  fdk-aac-encoder,
+  lame,
+  flac,
+  wavpack,
+  opusTools,
+  enableUnfree ? false,
+  monkeysAudio,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "grimripper";
+  version = "3.0.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "Salamandar";
+    repo = "GrimRipper";
+    rev = "refs/tags/v${finalAttrs.version}";
+    hash = "sha256-FMnEvHMMjk0DPmHwkCOHgO53YMKpYa3czpJ+RlhWn3c=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    libcddb
+  ];
+
+  runtimeDeps =
+    [
+      cdparanoia
+      vorbis-tools
+      fdk-aac-encoder
+      lame
+      flac
+      wavpack
+      opusTools
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+      vorbis-tools
+    ]
+    ++ lib.optionals enableUnfree [
+      monkeysAudio
+    ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(--prefix PATH : ${lib.makeBinPath finalAttrs.runtimeDeps})
+  '';
+
+  meta = {
+    description = "Graphical Audio CD ripper and encoder (fork of Asunder)";
+    homepage = "https://gitlab.gnome.org/Salamandar/GrimRipper";
+    license = lib.licenses.gpl2Only;
+    mainProgram = "grimripper";
+    maintainers = with lib.maintainers; [ aleksana ];
+    platforms = lib.platforms.unix;
+  };
+})
