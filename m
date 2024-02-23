From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] units: migrate to by-name
Date: Fri, 23 Feb 2024 11:14:11 +0000
Message-ID: <290852.patch.1c11fe5df472@nixpkgs.nixlore.dev>
In-Reply-To: <290852@nixpkgs.nixlore.dev>
References: <290852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290852/commits/1c11fe5df472d6d1bd56f4b7a369d235a14d9a6c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/units/package.nix | 70 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/units/default.nix | 70 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 70 insertions(+), 72 deletions(-)
 create mode 100644 pkgs/by-name/un/units/package.nix
 delete mode 100644 pkgs/tools/misc/units/default.nix

diff --git a/pkgs/by-name/un/units/package.nix b/pkgs/by-name/un/units/package.nix
new file mode 100644
index 000000000000..ec4228d60ed4
--- /dev/null
+++ b/pkgs/by-name/un/units/package.nix
@@ -0,0 +1,70 @@
+{ lib
+, fetchurl
+, python3
+, readline
+, stdenv
+, enableCurrenciesUpdater ? true
+}:
+
+let
+  pythonEnv = python3.withPackages(p: [
+    p.requests
+  ]);
+in stdenv.mkDerivation (finalAttrs: {
+  pname = "units";
+  version = "2.22";
+
+  src = fetchurl {
+    url = "mirror://gnu/units/units-${finalAttrs.version}.tar.gz";
+    hash = "sha256-XRPhIHch/ncm2Qa6HZLcDt2qn8JnWe0i47jRp5MSWEg=";
+  };
+
+  outputs = [ "out" "info" "man" ];
+
+  buildInputs = [
+    readline
+  ] ++ lib.optionals enableCurrenciesUpdater [
+    pythonEnv
+  ];
+
+  prePatch = lib.optionalString enableCurrenciesUpdater ''
+    substituteInPlace units_cur \
+      --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
+  '';
+
+  postInstall = lib.optionalString enableCurrenciesUpdater ''
+    cp units_cur ${placeholder "out"}/bin/
+  '';
+
+  doCheck = true;
+
+  meta = {
+    homepage = "https://www.gnu.org/software/units/";
+    description = "Unit conversion tool";
+    longDescription = ''
+      GNU Units converts quantities expressed in various systems of measurement
+      to their equivalents in other systems of measurement. Like many similar
+      programs, it can handle multiplicative scale changes. It can also handle
+      nonlinear conversions such as Fahrenheit to Celsius or wire gauge, and it
+      can convert from and to sums of units, such as converting between meters
+      and feet plus inches.
+
+      Beyond simple unit conversions, GNU Units can be used as a general-purpose
+      scientific calculator that keeps track of units in its calculations. You
+      can form arbitrary complex mathematical expressions of dimensions
+      including sums, products, quotients, powers, and even roots of
+      dimensions. Thus you can ensure accuracy and dimensional consistency when
+      working with long expressions that involve many different units that may
+      combine in complex ways.
+
+      The units are defined in an external data file. You can use the extensive
+      data file that comes with this program, or you can provide your own data
+      file to suit your needs. You can also use your own data file to supplement
+      the standard data file.
+    '';
+    license = with lib.licenses; [ gpl3Plus ];
+    mainProgram = "units";
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/tools/misc/units/default.nix b/pkgs/tools/misc/units/default.nix
deleted file mode 100644
index ec4228d60ed4..000000000000
--- a/pkgs/tools/misc/units/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ lib
-, fetchurl
-, python3
-, readline
-, stdenv
-, enableCurrenciesUpdater ? true
-}:
-
-let
-  pythonEnv = python3.withPackages(p: [
-    p.requests
-  ]);
-in stdenv.mkDerivation (finalAttrs: {
-  pname = "units";
-  version = "2.22";
-
-  src = fetchurl {
-    url = "mirror://gnu/units/units-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XRPhIHch/ncm2Qa6HZLcDt2qn8JnWe0i47jRp5MSWEg=";
-  };
-
-  outputs = [ "out" "info" "man" ];
-
-  buildInputs = [
-    readline
-  ] ++ lib.optionals enableCurrenciesUpdater [
-    pythonEnv
-  ];
-
-  prePatch = lib.optionalString enableCurrenciesUpdater ''
-    substituteInPlace units_cur \
-      --replace "#!/usr/bin/env python" ${pythonEnv}/bin/python
-  '';
-
-  postInstall = lib.optionalString enableCurrenciesUpdater ''
-    cp units_cur ${placeholder "out"}/bin/
-  '';
-
-  doCheck = true;
-
-  meta = {
-    homepage = "https://www.gnu.org/software/units/";
-    description = "Unit conversion tool";
-    longDescription = ''
-      GNU Units converts quantities expressed in various systems of measurement
-      to their equivalents in other systems of measurement. Like many similar
-      programs, it can handle multiplicative scale changes. It can also handle
-      nonlinear conversions such as Fahrenheit to Celsius or wire gauge, and it
-      can convert from and to sums of units, such as converting between meters
-      and feet plus inches.
-
-      Beyond simple unit conversions, GNU Units can be used as a general-purpose
-      scientific calculator that keeps track of units in its calculations. You
-      can form arbitrary complex mathematical expressions of dimensions
-      including sums, products, quotients, powers, and even roots of
-      dimensions. Thus you can ensure accuracy and dimensional consistency when
-      working with long expressions that involve many different units that may
-      combine in complex ways.
-
-      The units are defined in an external data file. You can use the extensive
-      data file that comes with this program, or you can provide your own data
-      file to suit your needs. You can also use your own data file to supplement
-      the standard data file.
-    '';
-    license = with lib.licenses; [ gpl3Plus ];
-    mainProgram = "units";
-    maintainers = with lib.maintainers; [ AndersonTorres ];
-    platforms = lib.platforms.all;
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 697abf7a8c40..094e9a0d014a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14715,8 +14715,6 @@ with pkgs;
     inherit (darwin) cctools;
   };
 
-  units = callPackage ../tools/misc/units { };
-
   unittest-cpp = callPackage ../development/libraries/unittest-cpp { };
 
   unnaturalscrollwheels = callPackage ../tools/inputmethods/unnaturalscrollwheels { };
