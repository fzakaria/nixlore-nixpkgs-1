From: "Rishik Yalamanchili" <73787402+Rishik-Y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add files via upload
Date: Fri, 14 Mar 2025 20:22:51 +0000
Message-ID: <389930.patch.33b7c001ae72@nixpkgs.nixlore.dev>
In-Reply-To: <389930@nixpkgs.nixlore.dev>
References: <389930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389930/commits/33b7c001ae7289c9f2b642006f8a5cbd081df607
X-GitHub-Login: Rishik-Y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xdg-desktop-portal-luminous/package.nix   | 71 +++++++++++++++++++
 1 file changed, 71 insertions(+)
 create mode 100644 pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix

diff --git a/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
new file mode 100644
index 000000000000..ddbcd084b716
--- /dev/null
+++ b/pkgs/by-name/xd/xdg-desktop-portal-luminous/package.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  meson,
+  ninja,
+  libclang,
+  clang,
+  xdg-desktop-portal,
+  slurp,
+  cairo,
+  pango,
+  libxkbcommon,
+  glib,
+  pipewire,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "xdg-desktop-portal-luminous";
+  version = "0.1.8";
+
+  src = fetchFromGitHub {
+    owner = "waycrate";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-7i6+arKWubziDmy07FocDDiJdOWAszhO7yOOI1iPfds=";
+  };
+
+  useFetchCargoVendor = true;
+  cargoHash = "sha256-fatlvc+MoAJZGW/5alnDu1PQyK6mnE0aNQAhrMg7Hio=";
+
+  nativeBuildInputs = [
+    pkg-config
+    meson
+    ninja
+    clang
+    libclang
+  ];
+  buildInputs = [
+    xdg-desktop-portal
+    slurp
+    cairo
+    pango
+    glib
+    pipewire
+    libxkbcommon
+  ];
+
+  LIBCLANG_PATH = "${libclang.lib}/lib";
+
+  configurePhase = ''
+    meson build --prefix=$out --libexecdir=$out/lib --buildtype=release
+  '';
+
+  buildPhase = ''
+    ninja -C build
+  '';
+
+  installPhase = ''
+    ninja -C build install
+  '';
+
+  meta = with lib; {
+    description = "xdg-desktop-portal backend for wlroots based compositors, providing screenshot and screencast";
+    homepage = "https://github.com/waycrate/xdg-desktop-portal-luminous";
+    license = licenses.gpl3;
+    platforms = platforms.linux;
+    maintainers = [ Rishik-Y ];
+  };
+}
