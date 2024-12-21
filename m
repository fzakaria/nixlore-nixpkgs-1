From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] babl: really enable gir on cross compilation
Date: Sat, 21 Dec 2024 16:41:20 +0000
Message-ID: <367157.patch.bc7b4bd4aa6c@nixpkgs.nixlore.dev>
In-Reply-To: <367157@nixpkgs.nixlore.dev>
References: <367157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367157/commits/bc7b4bd4aa6c3d48fcd7029e667b83a2d2432ace
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/babl/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/ba/babl/package.nix b/pkgs/by-name/ba/babl/package.nix
index bfccb384280f..ce72edcc6463 100644
--- a/pkgs/by-name/ba/babl/package.nix
+++ b/pkgs/by-name/ba/babl/package.nix
@@ -31,6 +31,8 @@ stdenv.mkDerivation (finalAttrs: {
     ./dev-prefix.patch
   ];
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     ninja
@@ -44,15 +46,16 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2
   ];
 
-  mesonFlags =
-    [
-      "-Dprefix-dev=${placeholder "dev"}"
-    ]
-    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-      # Docs are opt-out in native but opt-in in cross builds.
-      "-Dwith-docs=true"
-      "-Denable-gir=true"
-    ];
+  mesonFlags = [
+    (lib.mesonOption "prefix-dev" (placeholder "dev"))
+    (lib.mesonBool "with-docs" true)
+    (lib.mesonBool "enable-gir" true)
+  ];
+
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "dependency('vapigen'," "find_program('vapigen', native: true,"
+  '';
 
   postFixup = ''
     # Cannot be in postInstall, otherwise _multioutDocs hook in preFixup will move right back.
