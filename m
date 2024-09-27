From: "Paul Meyer" <49727155+katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vale{,Styles}: move to by-name
Date: Fri, 27 Sep 2024 11:55:27 +0000
Message-ID: <344862.patch.678716129165@nixpkgs.nixlore.dev>
In-Reply-To: <344862@nixpkgs.nixlore.dev>
References: <344862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344862/commits/6787161291651239b01f98c17f7b619646976e14
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <49727155+katexochen@users.noreply.github.com>
---
 pkgs/by-name/va/vale/package.nix |  65 +++++++++++++
 pkgs/by-name/va/vale/styles.nix  | 157 +++++++++++++++++++++++++++++++
 pkgs/tools/text/vale/default.nix |  65 -------------
 pkgs/tools/text/vale/styles.nix  | 157 -------------------------------
 pkgs/top-level/all-packages.nix  |   4 +-
 5 files changed, 223 insertions(+), 225 deletions(-)
 create mode 100644 pkgs/by-name/va/vale/package.nix
 create mode 100644 pkgs/by-name/va/vale/styles.nix
 delete mode 100644 pkgs/tools/text/vale/default.nix
 delete mode 100644 pkgs/tools/text/vale/styles.nix

diff --git a/pkgs/by-name/va/vale/package.nix b/pkgs/by-name/va/vale/package.nix
new file mode 100644
index 000000000000..3027258e7bd5
--- /dev/null
+++ b/pkgs/by-name/va/vale/package.nix
@@ -0,0 +1,65 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  makeBinaryWrapper,
+  symlinkJoin,
+  vale,
+  valeStyles,
+}:
+
+buildGoModule rec {
+  pname = "vale";
+  version = "3.7.1";
+
+  subPackages = [ "cmd/vale" ];
+
+  src = fetchFromGitHub {
+    owner = "errata-ai";
+    repo = "vale";
+    rev = "v${version}";
+    hash = "sha256-jb+ap+XQMrSqstgexycpgO+M2YyENDeSmMQXrV2FiM4=";
+  };
+
+  vendorHash = "sha256-0AeG0/ALU/mkXxVKzqGhxXLqq2XYmnF/ZRaZkJ5eQxU=";
+
+  ldflags = [
+    "-s"
+    "-X main.version=${version}"
+  ];
+
+  # Tests require network access
+  doCheck = false;
+
+  passthru.withStyles =
+    selector:
+    symlinkJoin {
+      name = "vale-with-styles-${vale.version}";
+      paths = [ vale ] ++ selector valeStyles;
+      nativeBuildInputs = [ makeBinaryWrapper ];
+      postBuild = ''
+        wrapProgram "$out/bin/vale" \
+          --set VALE_STYLES_PATH "$out/share/vale/styles/"
+      '';
+      meta = {
+        inherit (vale.meta) mainProgram;
+      };
+    };
+
+  meta = {
+    description = "Syntax-aware linter for prose built with speed and extensibility in mind";
+    longDescription = ''
+      Vale in Nixpkgs offers the helper `.withStyles` allow you to install it
+      predefined styles:
+
+      ```nix
+      vale.withStyles (s: [ s.alex s.google ])
+      ```
+    '';
+    homepage = "https://vale.sh/";
+    changelog = "https://github.com/errata-ai/vale/releases/tag/v${version}";
+    mainProgram = "vale";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/by-name/va/vale/styles.nix b/pkgs/by-name/va/vale/styles.nix
new file mode 100644
index 000000000000..6d2cd33577bd
--- /dev/null
+++ b/pkgs/by-name/va/vale/styles.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+let
+  buildStyle =
+    {
+      name,
+      stylePath ? name,
+      ...
+    }@args:
+    stdenvNoCC.mkDerivation (
+      {
+        pname = "vale-style-${lib.toLower name}";
+
+        dontConfigure = true;
+        dontBuild = true;
+        doCheck = false;
+        dontFixup = true;
+
+        installPhase = ''
+          runHook preInstall
+          mkdir -p $out/share/vale/styles
+          cp -R ${stylePath} "$out/share/vale/styles/${name}"
+          runHook postInstall
+        '';
+
+        passthru.updateScript = nix-update-script { };
+
+        meta = {
+          platforms = lib.platforms.all;
+          maintainers = with lib.maintainers; [ katexochen ];
+        } // (args.meta or { });
+      }
+      // removeAttrs args [
+        "meta"
+        "name"
+      ]
+    );
+in
+
+{
+  alex = buildStyle rec {
+    name = "alex";
+    version = "0.2.2";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "alex";
+      rev = "v${version}";
+      hash = "sha256-mfeMa+KlkqwyS+h+oo5p5+P2bsmZ0BOph2nbQiaoNqM=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
+      homepage = "https://github.com/errata-ai/alex";
+      license = lib.licenses.mit;
+    };
+  };
+
+  google = buildStyle rec {
+    name = "Google";
+    version = "0.6.1";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "Google";
+      rev = "v${version}";
+      hash = "sha256-jSmfUgzlIbDVh2zLtnTNpM/z6dHMp358F9adLZ5+qcw=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of the Google Developer Documentation Style Guide";
+      homepage = "https://github.com/errata-ai/Google";
+      license = lib.licenses.mit;
+    };
+  };
+
+  joblint = buildStyle rec {
+    name = "Joblint";
+    version = "0.4.1";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "Joblint";
+      rev = "v${version}";
+      hash = "sha256-zRz5ThOg5RLTZj3dYPe0PDvOF5DjO31lduSpi2Us87U=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of the Joblint linter";
+      homepage = "https://github.com/errata-ai/Joblint";
+      license = lib.licenses.mit;
+    };
+  };
+
+  microsoft = buildStyle rec {
+    name = "Microsoft";
+    version = "0.14.1";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "Microsoft";
+      rev = "v${version}";
+      hash = "sha256-4j05bIGAVEy6untUqtrUxdLKlhyOcJsbcsow8OxRp1A=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of the Microsoft Writing Style Guide";
+      homepage = "https://github.com/errata-ai/Microsoft";
+      license = lib.licenses.mit;
+    };
+  };
+
+  proselint = buildStyle rec {
+    name = "proselint";
+    version = "0.3.4";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "proselint";
+      rev = "v${version}";
+      hash = "sha256-ryKJDX1JrvDWVKLC5qQGctweDf74yuwEXxl/IqumM4s=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of Python's proselint linter";
+      homepage = "https://github.com/errata-ai/proselint";
+      license = lib.licenses.bsd3;
+    };
+  };
+
+  readability = buildStyle rec {
+    name = "Readability";
+    version = "0.1.1";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "readability";
+      rev = "v${version}";
+      hash = "sha256-5Y9v8QsZjC2w3/pGIcL5nBdhpogyJznO5IFa0s8VOOI=";
+    };
+    meta = {
+      description = "Vale-compatible implementations of many popular \"readability\" metrics";
+      homepage = "https://github.com/errata-ai/readability";
+      license = lib.licenses.mit;
+    };
+  };
+
+  write-good = buildStyle rec {
+    name = "write-good";
+    version = "0.4.1";
+    src = fetchFromGitHub {
+      owner = "errata-ai";
+      repo = "write-good";
+      rev = "v${version}";
+      hash = "sha256-W/eHlXklAVlAnY8nLPi/SIKsg8UUnH8UkH99BDo5yKk=";
+    };
+    meta = {
+      description = "Vale-compatible implementation of the write-good linter";
+      homepage = "https://github.com/errata-ai/write-good";
+      license = lib.licenses.mit;
+    };
+  };
+}
diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
deleted file mode 100644
index 3027258e7bd5..000000000000
--- a/pkgs/tools/text/vale/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  buildGoModule,
-  fetchFromGitHub,
-  makeBinaryWrapper,
-  symlinkJoin,
-  vale,
-  valeStyles,
-}:
-
-buildGoModule rec {
-  pname = "vale";
-  version = "3.7.1";
-
-  subPackages = [ "cmd/vale" ];
-
-  src = fetchFromGitHub {
-    owner = "errata-ai";
-    repo = "vale";
-    rev = "v${version}";
-    hash = "sha256-jb+ap+XQMrSqstgexycpgO+M2YyENDeSmMQXrV2FiM4=";
-  };
-
-  vendorHash = "sha256-0AeG0/ALU/mkXxVKzqGhxXLqq2XYmnF/ZRaZkJ5eQxU=";
-
-  ldflags = [
-    "-s"
-    "-X main.version=${version}"
-  ];
-
-  # Tests require network access
-  doCheck = false;
-
-  passthru.withStyles =
-    selector:
-    symlinkJoin {
-      name = "vale-with-styles-${vale.version}";
-      paths = [ vale ] ++ selector valeStyles;
-      nativeBuildInputs = [ makeBinaryWrapper ];
-      postBuild = ''
-        wrapProgram "$out/bin/vale" \
-          --set VALE_STYLES_PATH "$out/share/vale/styles/"
-      '';
-      meta = {
-        inherit (vale.meta) mainProgram;
-      };
-    };
-
-  meta = {
-    description = "Syntax-aware linter for prose built with speed and extensibility in mind";
-    longDescription = ''
-      Vale in Nixpkgs offers the helper `.withStyles` allow you to install it
-      predefined styles:
-
-      ```nix
-      vale.withStyles (s: [ s.alex s.google ])
-      ```
-    '';
-    homepage = "https://vale.sh/";
-    changelog = "https://github.com/errata-ai/vale/releases/tag/v${version}";
-    mainProgram = "vale";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/tools/text/vale/styles.nix b/pkgs/tools/text/vale/styles.nix
deleted file mode 100644
index 6d2cd33577bd..000000000000
--- a/pkgs/tools/text/vale/styles.nix
+++ /dev/null
@@ -1,157 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  nix-update-script,
-}:
-
-let
-  buildStyle =
-    {
-      name,
-      stylePath ? name,
-      ...
-    }@args:
-    stdenvNoCC.mkDerivation (
-      {
-        pname = "vale-style-${lib.toLower name}";
-
-        dontConfigure = true;
-        dontBuild = true;
-        doCheck = false;
-        dontFixup = true;
-
-        installPhase = ''
-          runHook preInstall
-          mkdir -p $out/share/vale/styles
-          cp -R ${stylePath} "$out/share/vale/styles/${name}"
-          runHook postInstall
-        '';
-
-        passthru.updateScript = nix-update-script { };
-
-        meta = {
-          platforms = lib.platforms.all;
-          maintainers = with lib.maintainers; [ katexochen ];
-        } // (args.meta or { });
-      }
-      // removeAttrs args [
-        "meta"
-        "name"
-      ]
-    );
-in
-
-{
-  alex = buildStyle rec {
-    name = "alex";
-    version = "0.2.2";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "alex";
-      rev = "v${version}";
-      hash = "sha256-mfeMa+KlkqwyS+h+oo5p5+P2bsmZ0BOph2nbQiaoNqM=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of the guidelines enforced by the alex linter";
-      homepage = "https://github.com/errata-ai/alex";
-      license = lib.licenses.mit;
-    };
-  };
-
-  google = buildStyle rec {
-    name = "Google";
-    version = "0.6.1";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "Google";
-      rev = "v${version}";
-      hash = "sha256-jSmfUgzlIbDVh2zLtnTNpM/z6dHMp358F9adLZ5+qcw=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of the Google Developer Documentation Style Guide";
-      homepage = "https://github.com/errata-ai/Google";
-      license = lib.licenses.mit;
-    };
-  };
-
-  joblint = buildStyle rec {
-    name = "Joblint";
-    version = "0.4.1";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "Joblint";
-      rev = "v${version}";
-      hash = "sha256-zRz5ThOg5RLTZj3dYPe0PDvOF5DjO31lduSpi2Us87U=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of the Joblint linter";
-      homepage = "https://github.com/errata-ai/Joblint";
-      license = lib.licenses.mit;
-    };
-  };
-
-  microsoft = buildStyle rec {
-    name = "Microsoft";
-    version = "0.14.1";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "Microsoft";
-      rev = "v${version}";
-      hash = "sha256-4j05bIGAVEy6untUqtrUxdLKlhyOcJsbcsow8OxRp1A=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of the Microsoft Writing Style Guide";
-      homepage = "https://github.com/errata-ai/Microsoft";
-      license = lib.licenses.mit;
-    };
-  };
-
-  proselint = buildStyle rec {
-    name = "proselint";
-    version = "0.3.4";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "proselint";
-      rev = "v${version}";
-      hash = "sha256-ryKJDX1JrvDWVKLC5qQGctweDf74yuwEXxl/IqumM4s=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of Python's proselint linter";
-      homepage = "https://github.com/errata-ai/proselint";
-      license = lib.licenses.bsd3;
-    };
-  };
-
-  readability = buildStyle rec {
-    name = "Readability";
-    version = "0.1.1";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "readability";
-      rev = "v${version}";
-      hash = "sha256-5Y9v8QsZjC2w3/pGIcL5nBdhpogyJznO5IFa0s8VOOI=";
-    };
-    meta = {
-      description = "Vale-compatible implementations of many popular \"readability\" metrics";
-      homepage = "https://github.com/errata-ai/readability";
-      license = lib.licenses.mit;
-    };
-  };
-
-  write-good = buildStyle rec {
-    name = "write-good";
-    version = "0.4.1";
-    src = fetchFromGitHub {
-      owner = "errata-ai";
-      repo = "write-good";
-      rev = "v${version}";
-      hash = "sha256-W/eHlXklAVlAnY8nLPi/SIKsg8UUnH8UkH99BDo5yKk=";
-    };
-    meta = {
-      description = "Vale-compatible implementation of the write-good linter";
-      homepage = "https://github.com/errata-ai/write-good";
-      license = lib.licenses.mit;
-    };
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4533750950db..f7fdc04b26fa 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -23622,9 +23622,7 @@ with pkgs;
 
   libva-vdpau-driver = callPackage ../development/libraries/libva-vdpau-driver { };
 
-  vale = callPackage ../tools/text/vale { };
-
-  valeStyles = recurseIntoAttrs (callPackages ../tools/text/vale/styles.nix { });
+  valeStyles = recurseIntoAttrs (callPackages ../by-name/va/vale/styles.nix { });
 
   valhalla = callPackage ../development/libraries/valhalla {
     boost = boost.override { enablePython = true; python = python3; };
