From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] gmobile: init at 0.2.1
Date: Fri, 16 Aug 2024 16:11:19 +0000
Message-ID: <335149.patch.3d2b19379492@nixpkgs.nixlore.dev>
In-Reply-To: <335149@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149/commits/3d2b1937949245b2e51111c227a919e3c7f582d4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmobile/package.nix | 55 +++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)
 create mode 100644 pkgs/by-name/gm/gmobile/package.nix

diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
new file mode 100644
index 000000000000..2b4c1c30b3b2
--- /dev/null
+++ b/pkgs/by-name/gm/gmobile/package.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  epoll-shim,
+  fetchFromGitLab,
+  glib,
+  json-glib,
+  meson,
+  ninja,
+  pkg-config,
+  gobject-introspection,
+  stdenv,
+  enableEpollShim ? lib.meta.availableOn stdenv.hostPlatform epoll-shim,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gmobile";
+  version = "0.2.1";
+
+  src = fetchFromGitLab {
+    pname = "gmobile-source";
+    inherit (finalAttrs) version;
+    domain = "gitlab.gnome.org";
+    owner = "World/Phosh";
+    repo = "gmobile";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-5OQ2JT7YeEYzKXafwgg0xJk2AvtFw2dtcH3mt+cm1bI=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ];
+
+  buildInputs = [
+    json-glib
+    glib
+    gobject-introspection
+  ] ++ lib.optionals enableEpollShim [ epoll-shim ];
+
+  meta = {
+    homepage = "https://world.pages.gitlab.gnome.org/Phosh/gmobile/";
+    description = "Functions useful in mobile related, glib based projects";
+    longDescription = ''
+      gmobile carries some helpers for glib based environments on mobile
+      devices. Some of those parts might move to glib or libgnome-desktop
+      eventually. It can be used as a shared library or git submodule. There
+      aren't any API stability guarantees at this point in time.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "gm-timeout";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.unix;
+  };
+})
