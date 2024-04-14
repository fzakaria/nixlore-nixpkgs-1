From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] split-monitor-workspaces: init at 1.1.0
Date: Sun, 14 Apr 2024 11:49:42 +0000
Message-ID: <304007.patch.07f0435e2851@nixpkgs.nixlore.dev>
In-Reply-To: <304007@nixpkgs.nixlore.dev>
References: <304007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304007/commits/07f0435e28515dd7cf9f29daa25cd1b3c3af6a38
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sp/split-monitor-workspaces/package.nix   | 41 +++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sp/split-monitor-workspaces/package.nix

diff --git a/pkgs/by-name/sp/split-monitor-workspaces/package.nix b/pkgs/by-name/sp/split-monitor-workspaces/package.nix
new file mode 100644
index 000000000000..107f728f66a9
--- /dev/null
+++ b/pkgs/by-name/sp/split-monitor-workspaces/package.nix
@@ -0,0 +1,41 @@
+{ lib
+, gcc13Stdenv
+, fetchFromGitHub
+, meson
+, ninja
+, pkg-config
+, hyprland
+, pango
+, cairo
+,
+}:
+gcc13Stdenv.mkDerivation rec {
+  pname = "split-monitor-workspaces";
+  version = "1.1.0";
+
+  src = fetchFromGitHub {
+    owner = "Duckonaut";
+    repo = pname;
+    rev = "b0ee3953eaeba70f3fba7c4368987d727779826a";
+    hash = "sha256-M9nGSYBieZNg/OgLqL7bX0S9Khlh4MFca0euGKwbuG4=";
+  };
+
+  BUILT_WITH_NOXWAYLAND = false;
+
+  nativeBuildInputs = [ meson ninja pkg-config ];
+  buildInputs =
+    [
+      hyprland
+      pango
+      cairo
+    ]
+    ++ hyprland.buildInputs;
+
+  meta = {
+    homepage = "https://github.com/Duckonaut/split-monitor-workspaces";
+    description = "Small Hyprland plugin to provide awesome-like workspace behavior";
+    license = lib.licenses.bsd3;
+    platforms = hyprland.meta.platforms;
+    maintainers = with lib.maintainers; [ yunfachi ];
+  };
+}
