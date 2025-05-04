From: "June Stepp" <git@junestepp.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] ankiAddons.adjust-sound-volume: init at 0.0.6
Date: Sun, 04 May 2025 04:22:23 +0000
Message-ID: <404045.patch.4c1ec45e5abf@nixpkgs.nixlore.dev>
In-Reply-To: <404045@nixpkgs.nixlore.dev>
References: <404045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404045/commits/4c1ec45e5abf6d18b3b3972845384f565ff1d4f9
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../addons/adjust-sound-volume/default.nix    | 23 +++++++++++++++++++
 pkgs/games/anki/addons/default.nix            |  2 +-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/games/anki/addons/adjust-sound-volume/default.nix

diff --git a/pkgs/games/anki/addons/adjust-sound-volume/default.nix b/pkgs/games/anki/addons/adjust-sound-volume/default.nix
new file mode 100644
index 000000000000..cdeb7d3d727a
--- /dev/null
+++ b/pkgs/games/anki/addons/adjust-sound-volume/default.nix
@@ -0,0 +1,23 @@
+{
+  lib,
+  anki-utils,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+anki-utils.buildAnkiAddon (finalAttrs: {
+  pname = "adjust-sound-volume";
+  version = "0.0.6";
+  src = fetchFromGitHub {
+    owner = "mnogu";
+    repo = "adjust-sound-volume";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-6reIUz+tHKd4KQpuofLa/tIL5lCloj3yODZ8Cz29jFU=";
+  };
+  passthru.updateScript = nix-update-script { };
+  meta = {
+    description = "Add a new menu item for adjusting the sound volume";
+    homepage = "https://github.com/mnogu/adjust-sound-volume";
+    license = lib.licenses.agpl3Plus;
+    maintainers = with lib.maintainers; [ junestepp ];
+  };
+})
diff --git a/pkgs/games/anki/addons/default.nix b/pkgs/games/anki/addons/default.nix
index e4090644a690..e4808f566295 100644
--- a/pkgs/games/anki/addons/default.nix
+++ b/pkgs/games/anki/addons/default.nix
@@ -2,5 +2,5 @@
   callPackage,
 }:
 {
-
+  adjust-sound-volume = callPackage ./adjust-sound-volume { };
 }
