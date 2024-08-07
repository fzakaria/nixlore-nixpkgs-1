From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nzbhydra2: move to by-name
Date: Wed, 07 Aug 2024 19:23:50 +0000
Message-ID: <333065.patch.411c3eec3be1@nixpkgs.nixlore.dev>
In-Reply-To: <333065@nixpkgs.nixlore.dev>
References: <333065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333065/commits/411c3eec3be112e5dcce833b53ac29fcf84fd4f4
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nz/nzbhydra2/package.nix | 48 +++++++++++++++++++++++++++
 pkgs/servers/nzbhydra2/default.nix    | 48 ---------------------------
 pkgs/top-level/all-packages.nix       |  5 ---
 3 files changed, 48 insertions(+), 53 deletions(-)
 create mode 100644 pkgs/by-name/nz/nzbhydra2/package.nix
 delete mode 100644 pkgs/servers/nzbhydra2/default.nix

diff --git a/pkgs/by-name/nz/nzbhydra2/package.nix b/pkgs/by-name/nz/nzbhydra2/package.nix
new file mode 100644
index 000000000000..d92d9904aab4
--- /dev/null
+++ b/pkgs/by-name/nz/nzbhydra2/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenv,
+  fetchzip,
+  makeWrapper,
+  openjdk17,
+  python3,
+  unzip,
+}:
+stdenv.mkDerivation rec {
+  pname = "nzbhydra2";
+  version = "7.3.0";
+
+  src = fetchzip {
+    url = "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-generic.zip";
+    hash = "sha256-ybI6nCw8yY2XceXiMkION7/p7gl58lrAPpUq6EpManU=";
+    stripRoot = false;
+  };
+
+  nativeBuildInputs = [
+    openjdk17
+    makeWrapper
+    unzip
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -d -m 755 "$out/lib/${pname}"
+    cp -dpr --no-preserve=ownership "lib" "readme.md" "$out/lib/nzbhydra2"
+    install -D -m 755 "nzbhydra2wrapperPy3.py" "$out/lib/nzbhydra2/nzbhydra2wrapperPy3.py"
+
+    makeWrapper ${python3}/bin/python $out/bin/nzbhydra2 \
+      --add-flags "$out/lib/nzbhydra2/nzbhydra2wrapperPy3.py" \
+      --prefix PATH ":" ${openjdk17}/bin
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Usenet meta search";
+    homepage = "https://github.com/theotherp/nzbhydra2";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ matteopacini ];
+    platforms = lib.platforms.linux;
+    mainProgram = "nzbhydra2";
+  };
+}
diff --git a/pkgs/servers/nzbhydra2/default.nix b/pkgs/servers/nzbhydra2/default.nix
deleted file mode 100644
index 080a147931ed..000000000000
--- a/pkgs/servers/nzbhydra2/default.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchzip,
-  makeWrapper,
-  jre,
-  python3,
-  unzip,
-}:
-stdenv.mkDerivation rec {
-  pname = "nzbhydra2";
-  version = "7.3.0";
-
-  src = fetchzip {
-    url = "https://github.com/theotherp/${pname}/releases/download/v${version}/${pname}-${version}-generic.zip";
-    hash = "sha256-ybI6nCw8yY2XceXiMkION7/p7gl58lrAPpUq6EpManU=";
-    stripRoot = false;
-  };
-
-  nativeBuildInputs = [
-    jre
-    makeWrapper
-    unzip
-  ];
-
-  installPhase = ''
-    runHook preInstall
-
-    install -d -m 755 "$out/lib/${pname}"
-    cp -dpr --no-preserve=ownership "lib" "readme.md" "$out/lib/nzbhydra2"
-    install -D -m 755 "nzbhydra2wrapperPy3.py" "$out/lib/nzbhydra2/nzbhydra2wrapperPy3.py"
-
-    makeWrapper ${python3}/bin/python $out/bin/nzbhydra2 \
-      --add-flags "$out/lib/nzbhydra2/nzbhydra2wrapperPy3.py" \
-      --prefix PATH ":" ${jre}/bin
-
-    runHook postInstall
-  '';
-
-  meta = {
-    description = "Usenet meta search";
-    homepage = "https://github.com/theotherp/nzbhydra2";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ matteopacini ];
-    platforms = lib.platforms.linux;
-    mainProgram = "nzbhydra2";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 150c5785dcc0..d835f9192cad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10945,11 +10945,6 @@ with pkgs;
 
   nzbget = callPackage ../tools/networking/nzbget { };
 
-  nzbhydra2 = callPackage ../servers/nzbhydra2 {
-    # Requires Java 17, not lower, not higher
-    jre = openjdk17;
-  };
-
   oapi-codegen = callPackage ../tools/networking/oapi-codegen { };
 
   oath-toolkit = callPackage ../tools/security/oath-toolkit { };
