From: "RatCornu" <balthazar.patiachvili@crans.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pingvin-share: 1.11.1 -> 1.13.0 Moved pingvin-share in pkgs/servers/web-app folder
Date: Mon, 26 May 2025 11:49:37 +0000
Message-ID: <411090.patch.9456b271f4f8@nixpkgs.nixlore.dev>
In-Reply-To: <411090@nixpkgs.nixlore.dev>
References: <411090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411090/commits/9456b271f4f86303a6562ec8d8cf0e14acf3b915
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/pingvin-share/backend.nix        | 50 -------------------
 pkgs/servers/pingvin-share/default.nix        | 21 --------
 pkgs/servers/pingvin-share/frontend.nix       | 42 ----------------
 .../web-apps/pingvin-share/backend.nix        | 50 +++++++++++++++++++
 .../web-apps/pingvin-share/default.nix        | 21 ++++++++
 .../web-apps/pingvin-share/frontend.nix       | 42 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +-
 7 files changed, 114 insertions(+), 114 deletions(-)
 delete mode 100644 pkgs/servers/pingvin-share/backend.nix
 delete mode 100644 pkgs/servers/pingvin-share/default.nix
 delete mode 100644 pkgs/servers/pingvin-share/frontend.nix
 create mode 100644 pkgs/servers/web-apps/pingvin-share/backend.nix
 create mode 100644 pkgs/servers/web-apps/pingvin-share/default.nix
 create mode 100644 pkgs/servers/web-apps/pingvin-share/frontend.nix

diff --git a/pkgs/servers/pingvin-share/backend.nix b/pkgs/servers/pingvin-share/backend.nix
deleted file mode 100644
index 0fe2cddcefdf..000000000000
--- a/pkgs/servers/pingvin-share/backend.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  vips,
-  pkg-config,
-  prisma,
-  src,
-  version,
-  nixosTests,
-}:
-
-buildNpmPackage {
-  pname = "pingvin-share-backend";
-  inherit version;
-
-  src = "${src}/backend";
-
-  npmInstallFlags = [ "--build-from-source" ];
-  installPhase = ''
-    cp -r . $out
-    ln -s $out/node_modules/.bin $out/bin
-  '';
-
-  preBuild = ''
-    prisma generate
-  '';
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [
-    pkg-config
-    prisma
-  ];
-
-  npmDepsHash = "sha256-o++v2dy9Cq2DW1owY8ea2wRr8wxr0bzuswd3ljM5Rbg=";
-  makeCacheWritable = true;
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests = {
-    pingvin-share = nixosTests.pingvin-share;
-  };
-
-  meta = with lib; {
-    description = "Backend of pingvin-share, a self-hosted file sharing platform";
-    homepage = "https://github.com/stonith404/pingvin-share";
-    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
-    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ ratcornu ];
-  };
-}
diff --git a/pkgs/servers/pingvin-share/default.nix b/pkgs/servers/pingvin-share/default.nix
deleted file mode 100644
index d230a01ca261..000000000000
--- a/pkgs/servers/pingvin-share/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  callPackage,
-  fetchFromGitHub,
-  recurseIntoAttrs,
-}:
-
-let
-  version = "1.11.1";
-  src = fetchFromGitHub {
-    owner = "stonith404";
-    repo = "pingvin-share";
-    rev = "v${version}";
-    hash = "sha256-ye26VyfeKcQk1gTLxVqsYmrqK0nqmU2Cl+fIrWdryLQ=";
-  };
-in
-
-recurseIntoAttrs {
-  backend = callPackage ./backend.nix { inherit src version; };
-
-  frontend = callPackage ./frontend.nix { inherit src version; };
-}
diff --git a/pkgs/servers/pingvin-share/frontend.nix b/pkgs/servers/pingvin-share/frontend.nix
deleted file mode 100644
index 92035856fbde..000000000000
--- a/pkgs/servers/pingvin-share/frontend.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  vips,
-  pkg-config,
-  src,
-  version,
-  nixosTests,
-}:
-
-buildNpmPackage {
-  pname = "pingvin-share-frontend";
-  inherit version;
-
-  src = "${src}/frontend";
-
-  npmInstallFlags = [ "--build-from-source" ];
-  installPhase = ''
-    cp -r . $out
-    ln -s $out/node_modules/.bin $out/bin
-  '';
-
-  buildInputs = [ vips ];
-  nativeBuildInputs = [ pkg-config ];
-
-  npmDepsHash = "sha256-OLlh1YLS+fKw9Mcc2y724+WyK/j80McM2nGDLf2UzPA=";
-  makeCacheWritable = true;
-  npmFlags = [ "--legacy-peer-deps" ];
-
-  passthru.tests = {
-    pingvin-share = nixosTests.pingvin-share;
-  };
-
-  meta = with lib; {
-    description = "Frontend of pingvin-share, a self-hosted file sharing platform";
-    homepage = "https://github.com/stonith404/pingvin-share";
-    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
-    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ ratcornu ];
-  };
-}
diff --git a/pkgs/servers/web-apps/pingvin-share/backend.nix b/pkgs/servers/web-apps/pingvin-share/backend.nix
new file mode 100644
index 000000000000..787f9b4870c9
--- /dev/null
+++ b/pkgs/servers/web-apps/pingvin-share/backend.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildNpmPackage,
+  vips,
+  pkg-config,
+  prisma,
+  src,
+  version,
+  nixosTests,
+}:
+
+buildNpmPackage {
+  pname = "pingvin-share-backend";
+  inherit version;
+
+  src = "${src}/backend";
+
+  npmInstallFlags = [ "--build-from-source" ];
+  installPhase = ''
+    cp -r . $out
+    ln -s $out/node_modules/.bin $out/bin
+  '';
+
+  preBuild = ''
+    prisma generate
+  '';
+
+  buildInputs = [ vips ];
+  nativeBuildInputs = [
+    pkg-config
+    prisma
+  ];
+
+  npmDepsHash = "sha256-bc2suSGa7YTonIhUxEtNzdIUeUBubwJ6upW2tydVCnU=";
+  makeCacheWritable = true;
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  passthru.tests = {
+    pingvin-share = nixosTests.pingvin-share;
+  };
+
+  meta = with lib; {
+    description = "Backend of pingvin-share, a self-hosted file sharing platform";
+    homepage = "https://github.com/stonith404/pingvin-share";
+    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
+    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ratcornu ];
+  };
+}
diff --git a/pkgs/servers/web-apps/pingvin-share/default.nix b/pkgs/servers/web-apps/pingvin-share/default.nix
new file mode 100644
index 000000000000..08a1907646b7
--- /dev/null
+++ b/pkgs/servers/web-apps/pingvin-share/default.nix
@@ -0,0 +1,21 @@
+{
+  callPackage,
+  fetchFromGitHub,
+  recurseIntoAttrs,
+}:
+
+let
+  version = "1.13.0";
+  src = fetchFromGitHub {
+    owner = "stonith404";
+    repo = "pingvin-share";
+    rev = "v${version}";
+    hash = "sha256-FWc0Yo2Phh8ee5izHj0ol1pwLSVJgIqyeaJo1o4drsM=";
+  };
+in
+
+recurseIntoAttrs {
+  backend = callPackage ./backend.nix { inherit src version; };
+
+  frontend = callPackage ./frontend.nix { inherit src version; };
+}
diff --git a/pkgs/servers/web-apps/pingvin-share/frontend.nix b/pkgs/servers/web-apps/pingvin-share/frontend.nix
new file mode 100644
index 000000000000..bf320dd95531
--- /dev/null
+++ b/pkgs/servers/web-apps/pingvin-share/frontend.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildNpmPackage,
+  vips,
+  pkg-config,
+  src,
+  version,
+  nixosTests,
+}:
+
+buildNpmPackage {
+  pname = "pingvin-share-frontend";
+  inherit version;
+
+  src = "${src}/frontend";
+
+  npmInstallFlags = [ "--build-from-source" ];
+  installPhase = ''
+    cp -r . $out
+    ln -s $out/node_modules/.bin $out/bin
+  '';
+
+  buildInputs = [ vips ];
+  nativeBuildInputs = [ pkg-config ];
+
+  npmDepsHash = "sha256-ykq98Bd67TY/t8JYraii7XnCIoSLk454decdHpQGorw=";
+  makeCacheWritable = true;
+  npmFlags = [ "--legacy-peer-deps" ];
+
+  passthru.tests = {
+    pingvin-share = nixosTests.pingvin-share;
+  };
+
+  meta = with lib; {
+    description = "Frontend of pingvin-share, a self-hosted file sharing platform";
+    homepage = "https://github.com/stonith404/pingvin-share";
+    downloadPage = "https://github.com/stonith404/pingvin-share/releases";
+    changelog = "https://github.com/stonith404/pingvin-share/releases/tag/v${version}";
+    license = licenses.bsd2;
+    maintainers = with maintainers; [ ratcornu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 21affad468e6..111e797e422a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9331,7 +9331,7 @@ with pkgs;
     physfs
     ;
 
-  pingvin-share = callPackage ../servers/pingvin-share { };
+  pingvin-share = callPackage ../servers/web-apps/pingvin-share { };
 
   pipelight = callPackage ../tools/misc/pipelight {
     stdenv = stdenv_32bit;
