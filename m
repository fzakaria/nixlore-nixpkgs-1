From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-disk: init 2.3.2
Date: Mon, 17 Feb 2025 11:21:46 +0000
Message-ID: <382799.patch.6ec5c5bb265d@nixpkgs.nixlore.dev>
In-Reply-To: <382799@nixpkgs.nixlore.dev>
References: <382799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382799/commits/6ec5c5bb265d1ff94703dd24f08c6b539529ba6f
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-disk/package.nix | 87 ++++++++++++++++++++++++++++
 1 file changed, 87 insertions(+)
 create mode 100644 pkgs/by-name/ni/nix-disk/package.nix

diff --git a/pkgs/by-name/ni/nix-disk/package.nix b/pkgs/by-name/ni/nix-disk/package.nix
new file mode 100644
index 000000000000..fe423c62f607
--- /dev/null
+++ b/pkgs/by-name/ni/nix-disk/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  wrapGAppsHook4,
+  pkg-config,
+  gtk4,
+  libadwaita,
+  gettext,
+  parted,
+  e2fsprogs,
+  util-linux,
+  versionCheckHook,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "nix-disk";
+  version = "2.3.2";
+
+  src = fetchFromGitHub {
+    owner = "liberodark";
+    repo = "nix-disk";
+    rev = "fc2db0e262f094fb9aa976e9d2838419e0a70c1b";
+    hash = "sha256-v1h7HdJFN0gXRMjjRWEDihhycco+7/V6c6xTsxh51eI=";
+  };
+
+  cargoHash = "sha256-jqe5Sa89tKdD4aLNiOFz/272cCFXRRStvr5F5FXSzZc=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+    gettext
+  ];
+
+  buildInputs = [
+    gtk4
+    libadwaita
+  ];
+
+  postInstall = ''
+    # Install icons
+    for size in 16 32 48 64 128 256 512; do
+      install -Dm644 data/icons/nix-disk-''${size}x''${size}.png \
+        $out/share/icons/hicolor/''${size}x''${size}/apps/nix-disk.png
+    done
+
+    # Install desktop file
+    install -Dm644 data/nix-disk.desktop.in $out/share/applications/nix-disk.desktop
+
+    # Install polkit policy
+    install -Dm644 data/org.glfos.nixdiskmanager.in \
+      $out/share/polkit-1/actions/org.glfos.nixdiskmanager.policy
+
+    # Compile and install translations
+    for po in po/*.po; do
+      lang=$(basename "$po" .po)
+      mkdir -p $out/share/locale/$lang/LC_MESSAGES
+      msgfmt -o $out/share/locale/$lang/LC_MESSAGES/nix-disk.mo "$po"
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : "${
+        lib.makeBinPath [
+          parted
+          e2fsprogs
+          util-linux
+        ]
+      }"
+    )
+  '';
+
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern GTK4/Libadwaita GUI for managing disk mount configurations on NixOS";
+    homepage = "https://github.com/liberodark/nix-disk";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ liberodark ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nix-disk";
+  };
+})
