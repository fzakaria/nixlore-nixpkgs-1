From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] wxsqlite3: use new apple sdk pattern
Date: Sun, 05 Jan 2025 14:48:11 +0000
Message-ID: <371146.patch.18ef4bc051ae@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/18ef4bc051ae83c644d76c1c9f1978926c39c02c
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxsqlite3/package.nix         | 40 +++++++++++++++
 .../libraries/wxsqlite3/default.nix           | 49 -------------------
 pkgs/top-level/all-packages.nix               |  6 ---
 3 files changed, 40 insertions(+), 55 deletions(-)
 create mode 100644 pkgs/by-name/wx/wxsqlite3/package.nix
 delete mode 100644 pkgs/development/libraries/wxsqlite3/default.nix

diff --git a/pkgs/by-name/wx/wxsqlite3/package.nix b/pkgs/by-name/wx/wxsqlite3/package.nix
new file mode 100644
index 000000000000..c88d1b68cab4
--- /dev/null
+++ b/pkgs/by-name/wx/wxsqlite3/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  wxGTK32,
+  sqlite,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wxsqlite3";
+  version = "4.10.0";
+
+  src = fetchFromGitHub {
+    owner = "utelle";
+    repo = "wxsqlite3";
+    rev = "v${version}";
+    hash = "sha256-1U8UF5FYKoigOLDMq1/nlchAdb8NeJhC6JluFDWNQ2M=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    sqlite
+    wxGTK32
+  ];
+
+  meta = with lib; {
+    homepage = "https://utelle.github.io/wxsqlite3/";
+    description = "C++ wrapper around the public domain SQLite 3.x for wxWidgets";
+    platforms = platforms.unix;
+    maintainers = [ ];
+    license = with licenses; [
+      lgpl3Plus
+      gpl3Plus
+    ];
+  };
+}
diff --git a/pkgs/development/libraries/wxsqlite3/default.nix b/pkgs/development/libraries/wxsqlite3/default.nix
deleted file mode 100644
index c92c1113a1b2..000000000000
--- a/pkgs/development/libraries/wxsqlite3/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  wxGTK,
-  sqlite,
-  Cocoa,
-  setfile,
-  rez,
-  derez,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wxsqlite3";
-  version = "4.10.0";
-
-  src = fetchFromGitHub {
-    owner = "utelle";
-    repo = "wxsqlite3";
-    rev = "v${version}";
-    hash = "sha256-1U8UF5FYKoigOLDMq1/nlchAdb8NeJhC6JluFDWNQ2M=";
-  };
-
-  nativeBuildInputs = [ autoreconfHook ];
-
-  buildInputs =
-    [
-      sqlite
-      wxGTK
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isDarwin) [
-      Cocoa
-      setfile
-      rez
-      derez
-    ];
-
-  meta = with lib; {
-    homepage = "https://utelle.github.io/wxsqlite3/";
-    description = "C++ wrapper around the public domain SQLite 3.x for wxWidgets";
-    platforms = platforms.unix;
-    maintainers = [ ];
-    license = with licenses; [
-      lgpl3Plus
-      gpl3Plus
-    ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e00b572d113d..62f83f07c746 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18234,12 +18234,6 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
-  wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
-    wxGTK = wxGTK32;
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-    inherit (darwin.stubs) setfile rez derez;
-  };
-
   wxsqliteplus = callPackage ../development/libraries/wxsqliteplus {
     wxGTK = wxGTK32;
     inherit (darwin.apple_sdk.frameworks) Cocoa;
