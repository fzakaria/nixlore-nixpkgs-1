From: "Tor" <torberge@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] speki: init at 0.1.0
Date: Tue, 17 Jun 2025 05:56:24 +0000
Message-ID: <417442.patch.f95deb11280e@nixpkgs.nixlore.dev>
In-Reply-To: <417442@nixpkgs.nixlore.dev>
References: <417442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417442/commits/f95deb11280ed87f99008b9e470bbd2cff42098c
X-GitHub-Login: TBS1996
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speki/package.nix | 50 +++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/sp/speki/package.nix

diff --git a/pkgs/by-name/sp/speki/package.nix b/pkgs/by-name/sp/speki/package.nix
new file mode 100644
index 000000000000..e7ef3570c378
--- /dev/null
+++ b/pkgs/by-name/sp/speki/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  libiconv,
+  glib,
+  gtk3,
+  libsoup_3,
+  webkitgtk_4_1,
+  xdotool,
+  wrapGAppsHook3,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "speki";
+  version = "0.1.0-unstable-2025-06-17";
+
+  src = fetchFromGitHub {
+    owner = "tbs1996";
+    repo = "spekispace";
+    rev = "cc11bce95f63eda31f4e5fdf9df9736a36fe17b5";
+    hash = "sha256-bv3WOw1FyfBTombSqyAVEWnP092s8OQzkKr5TwnyplE=";
+  };
+
+  cargoHash = "sha256-ZHjompyL8xx9r5DWqIsyRa0Zq33f4Xngz8kNF0mdIzY=";
+
+  nativeBuildInputs = [
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    openssl
+    libiconv
+    glib
+    gtk3
+    libsoup_3
+    webkitgtk_4_1
+    xdotool
+  ];
+
+  meta = {
+    description = "Ontological flashcard app";
+    homepage = "https://github.com/tbs1996/spekispace";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ tbs1996 ];
+    mainProgram = "speki";
+  };
+})
