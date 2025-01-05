From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] wxsqliteplus: 0.3.6 -> 0.4.0
Date: Sun, 05 Jan 2025 14:48:12 +0000
Message-ID: <371146.patch.8ad3882f07d5@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/8ad3882f07d59fce3eff5c746d89c0c7e8490694
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wx/wxsqliteplus/package.nix      | 58 ++++++++++++++++
 .../libraries/wxsqliteplus/default.nix        | 66 -------------------
 pkgs/top-level/all-packages.nix               |  6 --
 3 files changed, 58 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/wx/wxsqliteplus/package.nix
 delete mode 100644 pkgs/development/libraries/wxsqliteplus/default.nix

diff --git a/pkgs/by-name/wx/wxsqliteplus/package.nix b/pkgs/by-name/wx/wxsqliteplus/package.nix
new file mode 100644
index 000000000000..8a64e7fec2b8
--- /dev/null
+++ b/pkgs/by-name/wx/wxsqliteplus/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  makeWrapper,
+  wxGTK32,
+  wxsqlite3,
+  sqlite,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "wxsqliteplus";
+  version = "0.4.0";
+
+  src = fetchFromGitHub {
+    owner = "guanlisheng";
+    repo = "wxsqliteplus";
+    rev = "v${version}";
+    hash = "sha256-gyH1Wlmg9xQy7xm7rhKZa7BFTFFN4JQHp3CHmzMkVOg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    makeWrapper
+  ];
+
+  buildInputs = [
+    wxGTK32
+    wxsqlite3
+    sqlite
+  ];
+
+  cmakeFlags = [
+    "-DWXSQLITE3_HAVE_CODEC=1"
+  ];
+
+  installPhase =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      mkdir -p $out/{Applications,bin}
+      mv wxSQLitePlus.app $out/Applications
+      makeWrapper $out/{Applications/wxSQLitePlus.app/Contents/MacOS,bin}/wxSQLitePlus
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      install -Dm755 wxSQLitePlus $out/bin/wxSQLitePlus
+    '';
+
+  meta = with lib; {
+    description = "Simple SQLite database browser built with wxWidgets";
+    mainProgram = "wxSQLitePlus";
+    homepage = "https://github.com/guanlisheng/wxsqliteplus";
+    license = licenses.gpl3Plus;
+    maintainers = [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/development/libraries/wxsqliteplus/default.nix b/pkgs/development/libraries/wxsqliteplus/default.nix
deleted file mode 100644
index 4b02de59fadb..000000000000
--- a/pkgs/development/libraries/wxsqliteplus/default.nix
+++ /dev/null
@@ -1,66 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  wxGTK,
-  wxsqlite3,
-  sqlite,
-  Cocoa,
-  setfile,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "wxsqliteplus";
-  version = "0.3.6";
-
-  src = fetchFromGitHub {
-    owner = "guanlisheng";
-    repo = "wxsqliteplus";
-    rev = "v${version}";
-    sha256 = "0mgfq813pli56mar7pdxlhwjf5k10j196rs3jd0nc8b6dkzkzlnf";
-  };
-
-  postPatch = ''
-    sed -i '/WX_CLEAR_ARRAY/s/$/;/' src/{createtable,sqlite3table}.cpp
-  '';
-
-  buildInputs = [
-    wxGTK
-    wxsqlite3
-    sqlite
-  ] ++ lib.optional stdenv.hostPlatform.isDarwin Cocoa;
-
-  makeFlags =
-    [
-      "LDFLAGS=-L${wxsqlite3}/lib"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      "SETFILE=${setfile}/bin/SetFile"
-    ];
-
-  preBuild = ''
-    sed -i -e 's|all: $(LIBPREFIX)wxsqlite$(LIBEXT)|all: |g' Makefile
-    sed -i -e 's|wxsqliteplus$(EXEEXT): $(WXSQLITEPLUS_OBJECTS) $(LIBPREFIX)wxsqlite$(LIBEXT)|wxsqliteplus$(EXEEXT):  $(WXSQLITEPLUS_OBJECTS) |g' Makefile
-    sed -i -e 's|-lwxsqlite |-lwxcode_${
-      if stdenv.hostPlatform.isDarwin then "osx_cocoau_wxsqlite3-3.2.0" else "gtk3u_wxsqlite3-3.2"
-    } |g' Makefile
-  '';
-
-  installPhase =
-    ''
-      install -D ${lib.optionalString stdenv.hostPlatform.isDarwin "wxsqliteplus.app/Contents/MacOS/"}wxsqliteplus $out/bin/wxsqliteplus
-    ''
-    + lib.optionalString stdenv.hostPlatform.isDarwin ''
-      mkdir -p $out/Applications
-      mv wxsqliteplus.app $out/Applications/
-    '';
-
-  meta = with lib; {
-    description = "Simple SQLite database browser built with wxWidgets";
-    mainProgram = "wxsqliteplus";
-    homepage = "https://github.com/guanlisheng/wxsqliteplus";
-    license = licenses.gpl3Plus;
-    maintainers = [ ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 62f83f07c746..0455a2e6c269 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18234,12 +18234,6 @@ with pkgs;
     openssl = openssl_1_1;
   };
 
-  wxsqliteplus = callPackage ../development/libraries/wxsqliteplus {
-    wxGTK = wxGTK32;
-    inherit (darwin.apple_sdk.frameworks) Cocoa;
-    inherit (darwin.stubs) setfile;
-  };
-
   xhyve = callPackage ../applications/virtualization/xhyve {
     inherit (darwin.apple_sdk.frameworks) Hypervisor vmnet;
     inherit (darwin.apple_sdk.libs) xpc;
