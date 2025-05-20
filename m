From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geteduroam: init at 0.10
Date: Tue, 20 May 2025 01:21:03 +0000
Message-ID: <408915.patch.636724d4a814@nixpkgs.nixlore.dev>
In-Reply-To: <408915@nixpkgs.nixlore.dev>
References: <408915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408915/commits/636724d4a81477c8cd8281c2ec277b8135b3652c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 65888ccba939931820b31123e890bcafabddb41f)
---
 pkgs/by-name/ge/geteduroam/package.nix | 92 ++++++++++++++++++++++++++
 1 file changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/ge/geteduroam/package.nix

diff --git a/pkgs/by-name/ge/geteduroam/package.nix b/pkgs/by-name/ge/geteduroam/package.nix
new file mode 100644
index 000000000000..626c641dc66a
--- /dev/null
+++ b/pkgs/by-name/ge/geteduroam/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  symlinkJoin,
+  versionCheckHook,
+  makeWrapper,
+  wrapGAppsHook4,
+  cairo,
+  gdk-pixbuf,
+  glib,
+  graphene,
+  gtk4,
+  libadwaita,
+  pango,
+}:
+
+buildGoModule (finalAttrs: {
+  pname = "geteduroam";
+  version = "0.10";
+
+  src = fetchFromGitHub {
+    owner = "geteduroam";
+    repo = "linux-app";
+    tag = finalAttrs.version;
+    hash = "sha256-Mtzt6i8vJ5M8T0vrAOxXhawlhCmCMEnDQz0Jo6uV88A=";
+  };
+
+  vendorHash = "sha256-b06wnqT88J7etNTFJ6nE9Uo0gOQOGvvs0vPNnJr6r4Q=";
+
+  subPackages = [
+    "cmd/geteduroam-gui"
+    "cmd/geteduroam-notifcheck"
+  ];
+
+  postInstall = ''
+    wrapProgram $out/bin/geteduroam-gui \
+      --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib \
+      ''${gappsWrapperArgs[@]}
+
+    # copy notifcheck service
+    mkdir -p $out/lib/systemd/system/
+    cp -v systemd/user/geteduroam/* $out/lib/systemd/system/
+    substituteInPlace $out/lib/systemd/system/geteduroam-notifs.service \
+      --replace-fail \
+        "ExecStart=/usr/bin/geteduroam-notifcheck" \
+        "ExecStart=$out/bin/geteduroam-notifcheck"
+
+    # copy icons and desktop entries
+    cp -r cmd/geteduroam-gui/resources/share $out/
+  '';
+
+  nativeBuildInputs = [
+    wrapGAppsHook4
+    makeWrapper
+  ];
+
+  dontWrapGApps = true;
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/geteduroam-gui";
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    libraryPath = symlinkJoin {
+      name = "eduroam-gui-puregotk-lib";
+      # based on https://github.com/jwijenbergh/puregotk/blob/bc1a52f44fd4c491947f7af85296c66173da17ba/internal/core/core.go#L41
+      paths = [
+        cairo
+        gdk-pixbuf
+        glib.out
+        graphene
+        gtk4
+        libadwaita
+        pango.out
+      ];
+    };
+  };
+
+  meta = {
+    description = "GUI client to configure eduroam";
+    homepage = "https://eduroam.app";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ pbsds ];
+    platforms = lib.platforms.linux;
+    changelog = "https://github.com/geteduroam/linux-app/releases/tag/${finalAttrs.version}";
+    mainProgram = "geteduroam-gui";
+  };
+})
