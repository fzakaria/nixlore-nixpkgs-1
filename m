From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] runemaster: init at 1.0.0
Date: Wed, 23 Apr 2025 20:37:55 +0000
Message-ID: <401228.patch.e0cdacbd2711@nixpkgs.nixlore.dev>
In-Reply-To: <401228@nixpkgs.nixlore.dev>
References: <401228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401228/commits/e0cdacbd271178b6610eb2de108612bf1e529592
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/runemaster/package.nix | 48 ++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ru/runemaster/package.nix

diff --git a/pkgs/by-name/ru/runemaster/package.nix b/pkgs/by-name/ru/runemaster/package.nix
new file mode 100644
index 000000000000..55926a01f127
--- /dev/null
+++ b/pkgs/by-name/ru/runemaster/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  gjs,
+  desktop-file-utils,
+  libadwaita,
+  gtk4,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "runemaster";
+  version = "1.0.0";
+
+  src = fetchFromGitHub {
+    owner = "johnfactotum";
+    repo = "runemaster";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bS/AzvelwQYIJvfK3XbvlQ8300/acHQPQTu0owYETqk=";
+  };
+
+  buildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+    gjs
+    desktop-file-utils
+  ];
+
+  nativeBuildInputs = [
+    libadwaita
+    gjs
+    gtk4
+  ];
+
+  meta = {
+    description = "Unleash the magic of Unicode characters";
+    homepage = "https://github.com/johnfactotum/runemaster/";
+    changelog = "https://github.com/johnfactotum/runemaster/release/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.awwpotato ];
+    mainProgram = "runemaster";
+  };
+})
