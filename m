From: "Stel Clementine" <dev@stelclementine.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] everforest-gtk-theme: update source, parameterize build
Date: Mon, 05 May 2025 06:58:57 +0000
Message-ID: <404294.patch.77cb7a87f9b4@nixpkgs.nixlore.dev>
In-Reply-To: <404294@nixpkgs.nixlore.dev>
References: <404294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404294/commits/77cb7a87f9b41a1f794ee62981d357aa10a0ff87
X-GitHub-Login: stelcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The author of everforest-gtk-theme has many themes which share a common
build system that has many options for design tweaks and icons. This
commit copies the work done to the tokyonight-gtk-theme derivation to
parameterize the build, allowing for much greater customization.
---
 .../ev/everforest-gtk-theme/package.nix       | 153 ++++++++++++++----
 1 file changed, 121 insertions(+), 32 deletions(-)

diff --git a/pkgs/by-name/ev/everforest-gtk-theme/package.nix b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
index 5b39290296ee..561b097a66d3 100644
--- a/pkgs/by-name/ev/everforest-gtk-theme/package.nix
+++ b/pkgs/by-name/ev/everforest-gtk-theme/package.nix
@@ -2,44 +2,133 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  gnome-shell,
+  sassc,
   gnome-themes-extra,
   gtk-engine-murrine,
+  unstableGitUpdater,
+  # By default, install both dark and light themes and icon sets
+  colorVariants ? [
+    "dark"
+    "light"
+  ],
+  sizeVariants ? [ "standard" ],
+  themeVariants ? [ "default" ],
+  tweakVariants ? [ ],
+  iconVariants ? [
+    "dark"
+    "light"
+  ],
 }:
 
-stdenvNoCC.mkDerivation {
+let
   pname = "everforest-gtk-theme";
-  version = "0-unstable-2023-03-20";
+  colorVariantList = [
+    "dark"
+    "light"
+  ];
+  sizeVariantList = [
+    "compact"
+    "standard"
+  ];
+  themeVariantList = [
+    "default"
+    "green"
+    "grey"
+    "orange"
+    "pink"
+    "purple"
+    "red"
+    "teal"
+    "yellow"
+    "all"
+  ];
+  tweakVariantList = [
+    "soft"
+    "medium"
+    "black"
+    "float"
+    "outline"
+  ];
+  iconVariantList = [
+    "dark"
+    "light"
+  ];
+in
+lib.checkListOfEnum "${pname}: colorVariants" colorVariantList colorVariants lib.checkListOfEnum
+  "${pname}: sizeVariants"
+  sizeVariantList
+  sizeVariants
+  lib.checkListOfEnum
+  "${pname}: themeVariants"
+  themeVariantList
+  themeVariants
+  lib.checkListOfEnum
+  "${pname}: tweakVariants"
+  tweakVariantList
+  tweakVariants
+  lib.checkListOfEnum
+  "${pname}: iconVariants"
+  iconVariantList
+  iconVariants
 
-  src = fetchFromGitHub {
-    owner = "Fausto-Korpsvart";
-    repo = "Everforest-GTK-Theme";
-    rev = "8481714cf9ed5148694f1916ceba8fe21e14937b";
-    hash = "sha256-NO12ku8wnW/qMHKxi5TL/dqBxH0+cZbe+fU0iicb9JU=";
-  };
+  stdenvNoCC.mkDerivation
+  {
+    inherit pname;
+    version = "0-unstable-2025-04-24";
 
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
+    src = fetchFromGitHub {
+      owner = "Fausto-Korpsvart";
+      repo = "Everforest-GTK-Theme";
+      rev = "934ca11a4d38d6ef1f3854bb6950fa559e15e65c";
+      hash = "sha256-U5Qsr5RH+MfKuPgexAiyQiQfLfLS4cpSJqc/+jX/53s=";
+    };
 
-  buildInputs = [
-    gnome-themes-extra
-  ];
+    propagatedUserEnvPkgs = [ gtk-engine-murrine ];
+
+    nativeBuildInputs = [
+      gnome-shell
+      sassc
+    ];
+    buildInputs = [ gnome-themes-extra ];
+
+    dontBuild = true;
+
+    passthru.updateScript = unstableGitUpdater { };
+
+    # Scanning 60000+ icons can be very slow
+    dontPatchShebangs = true;
+
+    postPatch = ''
+      patchShebangs themes/install.sh
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      mkdir -p $out/share/themes
+      cd themes
+      ./install.sh -n Everforest \
+      ${lib.optionalString (colorVariants != [ ]) "-c " + toString colorVariants} \
+      ${lib.optionalString (sizeVariants != [ ]) "-s " + toString sizeVariants} \
+      ${lib.optionalString (themeVariants != [ ]) "-t " + toString themeVariants} \
+      ${lib.optionalString (tweakVariants != [ ]) "--tweaks " + toString tweakVariants} \
+      -d "$out/share/themes"
+      cd ../icons
+      ${lib.optionalString (iconVariants != [ ]) ''
+        mkdir -p $out/share/icons
+        cp -a ${toString (map (v: "Everforest-${lib.toSentenceCase v}") iconVariants)} $out/share/icons/
+      ''}
+      runHook postInstall
+    '';
+
+    # Scanning 60000+ icons can be very slow
+    dontFixup = true;
 
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -p "$out/share/"{themes,icons}
-    cp -a icons/* "$out/share/icons/"
-    cp -a themes/* "$out/share/themes/"
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Everforest colour palette for GTK";
-    homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
-    license = licenses.gpl3Only;
-    maintainers = with maintainers; [ jn-sena ];
-    platforms = platforms.unix;
-  };
-}
+    meta = with lib; {
+      description = "Everforest colour palette for GTK";
+      homepage = "https://github.com/Fausto-Korpsvart/Everforest-GTK-Theme";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [ jn-sena ];
+      platforms = platforms.unix;
+    };
+  }
