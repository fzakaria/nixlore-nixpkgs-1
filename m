From: "IbrahimOuhamou" <ouhamouy10@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] added package popping-dikr
Date: Wed, 17 Jul 2024 12:34:00 +0000
Message-ID: <327904.patch.f285eb62c6ac@nixpkgs.nixlore.dev>
In-Reply-To: <327904@nixpkgs.nixlore.dev>
References: <327904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327904/commits/f285eb62c6acad24e43a4de063bdad8dbd1ca344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/popping-dikr/default.nix | 38 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/by-name/po/popping-dikr/default.nix

diff --git a/pkgs/by-name/po/popping-dikr/default.nix b/pkgs/by-name/po/popping-dikr/default.nix
new file mode 100644
index 000000000000..0c26c93ca31a
--- /dev/null
+++ b/pkgs/by-name/po/popping-dikr/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bca72068589a..5e30c50ab3e7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -30884,6 +30884,8 @@ with pkgs;
   gum = callPackage ../applications/misc/gum { };
   pop = callPackage ../applications/misc/pop { };
 
+  popping-dikr = callPackage ../by-name/po/popping-dikr { };
+
   hydrus = python3Packages.callPackage ../applications/graphics/hydrus {
     inherit miniupnpc swftools;
     inherit (qt6) wrapQtAppsHook qtbase qtcharts;
