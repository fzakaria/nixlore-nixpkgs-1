From: "Daniil Bright" <pixelcmnd@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] piki: init at 0.7.1
Date: Fri, 27 Nov 2026 19:16:23 +0000
Message-ID: <594310.patch.dbd0babeef33@nixpkgs.nixlore.dev>
In-Reply-To: <594310@nixpkgs.nixlore.dev>
References: <594310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594310/commits/dbd0babeef339b87feadc70dd8f5a14c9e6409ed
X-GitHub-Login: pixelcmnd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127191623.rIHnf9JCC0n6KbG7xwT4grkY2LUlIU4N3HsR8EEZ6EQ@z>

---
 pkgs/by-name/pi/piki/package.nix | 94 ++++++++++++++++++++++++++++++++
 1 file changed, 94 insertions(+)
 create mode 100644 pkgs/by-name/pi/piki/package.nix

diff --git a/pkgs/by-name/pi/piki/package.nix b/pkgs/by-name/pi/piki/package.nix
new file mode 100644
index 000000000000..081e91bf2177
--- /dev/null
+++ b/pkgs/by-name/pi/piki/package.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nix-update-script,
+  cmake,
+  dbus,
+  pkg-config,
+  libx11,
+  libxext,
+  libxft,
+  libxinerama,
+  libxcursor,
+  libxrender,
+  libxfixes,
+  cairo,
+  pango,
+  fontconfig,
+  freetype,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  libxkbcommon,
+  libdecor,
+  sysprof,
+}:
+
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "piki";
+  version = "0.7.1";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "roblillack";
+    repo = "piki";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-EAJl0cnwP8h8GG1XTefm5H3fGrELlZaTWAwWjzQUtOE=";
+  };
+
+  cargoHash = "sha256-4fJNbx37f+3DHoyfzAjmxdl46m+fFxJh2M4H4x5eXhw=";
+
+  nativeBuildInputs = [
+    cmake
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    pkg-config
+    wayland-scanner
+  ];
+
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+    cairo
+    dbus
+    pango
+    fontconfig
+    freetype
+
+    wayland
+    wayland-protocols
+    libxkbcommon
+    libdecor
+
+    libx11
+    libxext
+    libxft
+    libxinerama
+    libxcursor
+    libxrender
+    libxfixes
+    sysprof
+  ];
+
+  # These integration tests require localhost TCP sockets,
+  # which are unavailable in nix sandbox
+  checkFlags = [
+    "--skip=rejects_path_traversal"
+    "--skip=serves_current_note_with_rewritten_links_and_reload_script"
+    "--skip=root_redirects_to_current_note"
+    "--skip=serves_other_notes_from_disk_and_404s_unknown"
+    "--skip=version_endpoint_tracks_live_updates"
+    "--skip=selection_highlight_is_served_and_cleared"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "A simple personal wiki";
+    homepage = "https://github.com/roblillack/piki";
+    changelog = "https://github.com/roblillack/piki/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pixelcmnd ];
+    mainProgram = "piki";
+  };
+})
