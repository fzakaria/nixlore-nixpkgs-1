From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] kanagawa-gtk-theme: 0-unstable-2023-07-03 -> 0-unstable-2025-04-24
Date: Fri, 02 May 2025 06:09:16 +0000
Message-ID: <403550.patch.8fbead4f7cc9@nixpkgs.nixlore.dev>
In-Reply-To: <403550@nixpkgs.nixlore.dev>
References: <403550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403550/commits/8fbead4f7cc997162fcecb151ec7cb0d2d02f89e
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/ka/kanagawa-gtk-theme/package.nix | 122 +++++++++++++-----
 1 file changed, 87 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
index 4f33ec40c797..7bfc944fa61e 100644
--- a/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
+++ b/pkgs/by-name/ka/kanagawa-gtk-theme/package.nix
@@ -4,40 +4,92 @@
   fetchFromGitHub,
   gtk3,
   gtk-engine-murrine,
+  sassc,
+  themeVariants ? [ ], # default: blue
+  colorVariants ? [ ], # default: all
+  sizeVariants ? [ ], # default: standard
+  tweaks ? [ ],
 }:
-stdenvNoCC.mkDerivation {
+let
   pname = "kanagawa-gtk-theme";
-  version = "0-unstable-2023-07-03";
-
-  src = fetchFromGitHub {
-    owner = "Fausto-Korpsvart";
-    repo = "Kanagawa-GKT-Theme";
-    rev = "35936a1e3bbd329339991b29725fc1f67f192c1e";
-    hash = "sha256-BZRmjVas8q6zsYbXFk4bCk5Ec/3liy9PQ8fqFGHAXe0=";
-  };
-
-  nativeBuildInputs = [
-    gtk3
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/themes
-    cp -a themes/* $out/share/themes
-
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "GTK theme with the Kanagawa colour palette";
-    homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ iynaix ];
-    platforms = gtk3.meta.platforms;
-  };
-}
+in
+lib.checkListOfEnum "${pname}: theme variants"
+  [
+    "default"
+    "purple"
+    "pink"
+    "red"
+    "orange"
+    "yellow"
+    "green"
+    "teal"
+    "grey"
+    "all"
+  ]
+  themeVariants
+  lib.checkListOfEnum
+  "${pname}: color variants"
+  [ "light" "dark" ]
+  colorVariants
+  lib.checkListOfEnum
+  "${pname}: size variants"
+  [ "standard" "compact" ]
+  sizeVariants
+  lib.checkListOfEnum
+  "${pname}: tweaks"
+  [
+    "dragon"
+    "black"
+    "outline"
+    "float"
+    "macos"
+  ]
+  tweaks
+
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-04-24";
+
+    src = fetchFromGitHub {
+      owner = "Fausto-Korpsvart";
+      repo = "Kanagawa-GKT-Theme";
+      rev = "825ac8d90e16ce612b487f29ee6db60b5dc63012";
+      hash = "sha256-YOA3qBtMcz0to2yOStd33rF4NGhZWiLAJMo7MHx9nqM=";
+    };
+
+    nativeBuildInputs = [
+      gtk3
+      sassc
+    ];
+
+    propagatedUserEnvPkgs = [
+      gtk-engine-murrine
+    ];
+
+    postPatch = ''
+      patchShebangs ./themes/install.sh
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      mkdir -p $out/share/themes
+      ./themes/install.sh --name "" \
+        ${lib.optionalString (themeVariants != [ ]) "--theme " + builtins.toString themeVariants} \
+        ${lib.optionalString (colorVariants != [ ]) "--color " + builtins.toString colorVariants} \
+        ${lib.optionalString (sizeVariants != [ ]) "--size " + builtins.toString sizeVariants} \
+        ${lib.optionalString (tweaks != [ ]) "--tweaks " + builtins.toString tweaks} \
+        --dest $out/share/themes
+
+      runHook postInstall
+    '';
+
+    meta = with lib; {
+      description = "GTK theme with the Kanagawa colour palette";
+      homepage = "https://github.com/Fausto-Korpsvart/Kanagawa-GKT-Theme";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ iynaix ];
+      platforms = platforms.linux;
+    };
+  }
