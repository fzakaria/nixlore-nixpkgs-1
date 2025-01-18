From: "genga" <genga898@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] waytrogen: init at 0.5.8
Date: Sat, 18 Jan 2025 20:24:31 +0000
Message-ID: <374883.patch.3473edffb04c@nixpkgs.nixlore.dev>
In-Reply-To: <374883@nixpkgs.nixlore.dev>
References: <374883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374883/commits/3473edffb04c189b6cb0223b6beef11465431365
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waytrogen: add platform
---
 pkgs/by-name/wa/waytrogen/package.nix | 59 +++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/wa/waytrogen/package.nix

diff --git a/pkgs/by-name/wa/waytrogen/package.nix b/pkgs/by-name/wa/waytrogen/package.nix
new file mode 100644
index 000000000000..561c5dbf55ab
--- /dev/null
+++ b/pkgs/by-name/wa/waytrogen/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  wrapGAppsHook4,
+  glib,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "waytrogen";
+  version = "0.5.8";
+
+  src = fetchFromGitHub {
+    owner = "nikolaizombie1";
+    repo = "waytrogen";
+    tag = version;
+    hash = "sha256-tq5cC0Z0kmrYopOGbdoAERBHQXrAw799zWdQP06rTYw=";
+  };
+
+  cargoHash = "sha256-05YfQBezDbQ8KfNvl/4Av5vf/rxJU3Ej6RDgSnSfjtM=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    glib
+  ];
+
+  postBuild = ''
+    install -Dm644 org.Waytrogen.Waytrogen.gschema.xml -t $out/share/gsettings-schemas/$name/glib-2.0/schemas
+    glib-compile-schemas $out/share/gsettings-schemas/$name/glib-2.0/schemas
+  '';
+
+  postInstall = ''
+    install -Dm644 waytrogen.desktop $out/share/applications/waytrogen.desktop
+    install -Dm644 README-Assets/WaytrogenLogo.svg $out/share/icons/hicolor/scalable/apps/waytrogen.svg
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightning fast wallpaper setter for Wayland";
+    longDescription = ''
+      A GUI wallpaper setter for Wayland that is a spiritual successor
+      for the minimalistic wallpaper changer for X11 nitrogen. Written purely
+      in the Rust 🦀 programming language. Supports hyprpaper, swaybg, mpvpaper and swww wallpaper changers.
+    '';
+    homepage = "https://github.com/nikolaizombie1/waytrogen";
+    changelog = "https://github.com/nikolaizombie1/waytrogen/releases/tag/${version}";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ genga898 ];
+    mainProgram = "waytrogen";
+    platforms = lib.platforms.linux;
+  };
+}
