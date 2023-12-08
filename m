From: =?utf-8?q?Felix_Schr=C3=B6ter?= <dev@felschr.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor-browser: fix support for input methods
Date: Fri, 08 Dec 2023 18:50:16 +0000
Message-ID: <272972.patch.a5517830b1b3@nixpkgs.nixlore.dev>
In-Reply-To: <272972@nixpkgs.nixlore.dev>
References: <272972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272972/commits/a5517830b1b3aece26b3d59be9b0035b5852f95e
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/networking/browsers/tor-browser/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/networking/browsers/tor-browser/default.nix b/pkgs/applications/networking/browsers/tor-browser/default.nix
index 76cdf1c1df5a..58dfeda2bd9b 100644
--- a/pkgs/applications/networking/browsers/tor-browser/default.nix
+++ b/pkgs/applications/networking/browsers/tor-browser/default.nix
@@ -398,6 +398,11 @@ stdenv.mkDerivation rec {
       DISPLAY="\''${DISPLAY:-}" \
       DBUS_SESSION_BUS_ADDRESS="\''${DBUS_SESSION_BUS_ADDRESS:-unix:path=\$XDG_RUNTIME_DIR/bus}" \\
       \
+      NIX_PROFILES="\''${NIX_PROFILES:-}" \
+      XMODIFIERS="\''${XMODIFIERS:-}" \
+      GTK_IM_MODULE="\''${GTK_IM_MODULE:-}" \
+      QT_IM_MODULE="\''${QT_IM_MODULE:-}" \
+      \
       XDG_DATA_HOME="\$HOME/.local/share" \
       XDG_DATA_DIRS="$WRAPPER_XDG_DATA_DIRS" \
       \
