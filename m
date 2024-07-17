From: "IbrahimOuhamou" <130257576+IbrahimOuhamou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Rename default.nix to package.nix
Date: Wed, 17 Jul 2024 12:34:01 +0000
Message-ID: <327904.patch.4a2d55f5384a@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904/commits/4a2d55f5384a1393b277adfc544cacd39da35f59
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popping-dikr/default.nix | 38 ------------------------
 pkgs/by-name/po/popping-dikr/package.nix | 38 ++++++++++++++++++++++++
 2 files changed, 38 insertions(+), 38 deletions(-)
 delete mode 100644 pkgs/by-name/po/popping-dikr/default.nix
 create mode 100644 pkgs/by-name/po/popping-dikr/package.nix

diff --git a/pkgs/by-name/po/popping-dikr/default.nix b/pkgs/by-name/po/popping-dikr/default.nix
deleted file mode 100644
index 0c26c93ca31a..000000000000
--- a/pkgs/by-name/po/popping-dikr/default.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-# بسم الله الرحمن الرحيم
-# la ilaha illa Allah Mohammed Rassoul Allah
-{ lib
-, stdenv
-, fetchgit
-, zig
-, SDL2
-, SDL2_ttf
-, pkg-config
-}:
-
-stdenv.mkDerivation rec {
-  pname = "popping-dikr";
-  version = "1.1.2";
-
-  src = fetchgit {
-    url = "https://github.com/muslimDevCommunity/PoppingDikr.git";
-    #url = "https://github.com/IbrahimOuhamou/popping-dikr.git";
-    rev = "78239ee4aef80ab3d4aa0cea0602ee5a7b78136c";
-    hash = "sha256-6uxvMTmRcGncVletEX2+GiIrZCX1gnG9lEp3ciwfL+A=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    SDL2.dev
-    SDL2_ttf
-    zig.hook
-  ];
-
-  meta = with lib; {
-    description = "Dikr app that shows itself every now and then";
-    homepage = "https://github.com/muslimDevCommunity/PoppingDikr";
-    # license = licenses.mit;
-    mainProgram = "popping-dikr";
-    inherit (zig.meta) platforms;
-  };
-}
diff --git a/pkgs/by-name/po/popping-dikr/package.nix b/pkgs/by-name/po/popping-dikr/package.nix
new file mode 100644
index 000000000000..0c26c93ca31a
--- /dev/null
+++ b/pkgs/by-name/po/popping-dikr/package.nix
@@ -0,0 +1,38 @@
+# بسم الله الرحمن الرحيم
+# la ilaha illa Allah Mohammed Rassoul Allah
+{ lib
+, stdenv
+, fetchgit
+, zig
+, SDL2
+, SDL2_ttf
+, pkg-config
+}:
+
+stdenv.mkDerivation rec {
+  pname = "popping-dikr";
+  version = "1.1.2";
+
+  src = fetchgit {
+    url = "https://github.com/muslimDevCommunity/PoppingDikr.git";
+    #url = "https://github.com/IbrahimOuhamou/popping-dikr.git";
+    rev = "78239ee4aef80ab3d4aa0cea0602ee5a7b78136c";
+    hash = "sha256-6uxvMTmRcGncVletEX2+GiIrZCX1gnG9lEp3ciwfL+A=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    SDL2.dev
+    SDL2_ttf
+    zig.hook
+  ];
+
+  meta = with lib; {
+    description = "Dikr app that shows itself every now and then";
+    homepage = "https://github.com/muslimDevCommunity/PoppingDikr";
+    # license = licenses.mit;
+    mainProgram = "popping-dikr";
+    inherit (zig.meta) platforms;
+  };
+}
