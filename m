From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] schedule: init at 0-unstable-2025-03-17
Date: Tue, 24 Jun 2025 17:42:24 +0000
Message-ID: <419639.patch.b4cd4ab074fd@nixpkgs.nixlore.dev>
In-Reply-To: <419639@nixpkgs.nixlore.dev>
References: <419639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419639/commits/b4cd4ab074fd810016ef4d2675ddf5f7758723ae
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/schedule/package.nix | 52 ++++++++++++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/sc/schedule/package.nix

diff --git a/pkgs/by-name/sc/schedule/package.nix b/pkgs/by-name/sc/schedule/package.nix
new file mode 100644
index 000000000000..dfe2b3044659
--- /dev/null
+++ b/pkgs/by-name/sc/schedule/package.nix
@@ -0,0 +1,52 @@
+{
+  appstream-glib,
+  desktop-file-utils,
+  fetchFromGitHub,
+  gettext,
+  gtk4,
+  json-glib,
+  lib,
+  libadwaita,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook4,
+  stdenv,
+}:
+
+stdenv.mkDerivation {
+  pname = "schedule";
+  version = "0-unstable-2025-03-17";
+
+  src = fetchFromGitHub {
+    owner = "zhrexl";
+    repo = "ThisWeekInMyLife";
+    rev = "f58f6db2eb0b4ddead4ac8db22babc0734b23a46";
+    hash = "sha256-cFVPdF0jO0TRGCbidz/oxVAUGRISNcQE9LTcvM3W89o=";
+  };
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [
+    appstream-glib
+    desktop-file-utils
+    gtk4
+    json-glib
+    libadwaita
+    gettext
+  ];
+
+  meta = {
+    description = "Kanban-styled planner that aims to help you organize your week";
+    mainProgram = "thisweekinmylife";
+    homepage = "https://github.com/zhrexl/ThisWeekInMyLife";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ FKouhai ];
+  };
+}
