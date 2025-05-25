From: "Edgar Pireyn" <edgar@pireyn.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] plant-it: init at 0.10.0
Date: Sun, 25 May 2025 10:01:07 +0000
Message-ID: <410753.patch.c8038975d0f8@nixpkgs.nixlore.dev>
In-Reply-To: <410753@nixpkgs.nixlore.dev>
References: <410753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410753/commits/c8038975d0f8c0edbdb35334a1da96afd1e37c42
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e2b421c1691083931f5517db3c5d57d8657aefe3)
---
 ...ove-test-needing-internet-connection.patch | 14 ++++++
 pkgs/by-name/pl/plant-it/package.nix          | 49 +++++++++++++++++++
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/by-name/pl/plant-it/Remove-test-needing-internet-connection.patch
 create mode 100644 pkgs/by-name/pl/plant-it/package.nix

diff --git a/pkgs/by-name/pl/plant-it/Remove-test-needing-internet-connection.patch b/pkgs/by-name/pl/plant-it/Remove-test-needing-internet-connection.patch
new file mode 100644
index 000000000000..7aa37554be89
--- /dev/null
+++ b/pkgs/by-name/pl/plant-it/Remove-test-needing-internet-connection.patch
@@ -0,0 +1,14 @@
+--- backend/src/test/resources/features/plants-and-species.feature
++++ backend/src/test/resources/features/plants-and-species.feature
+@@ -199,11 +199,8 @@
+     Then response is ok
+     * species "foo" is
+       | scientific_name | synonyms | family | genus | species | creator | externalId |
+       | foo             | synonym1 | fam    | gen   | foo     | USER    |            |
+-    * species "foo" has this image
+-      | image_id | image_url                | image_content |
+-      |          | https://dummyimage.com/1 |               |
+     * species "foo" has this care
+       | light | humidity | minTemp | maxTemp | phMax | phMin |
+       | 6     | 5        |         |         | 2     | 1     |
+     When user updates botanical info "foo"
\ No newline at end of file
diff --git a/pkgs/by-name/pl/plant-it/package.nix b/pkgs/by-name/pl/plant-it/package.nix
new file mode 100644
index 000000000000..0a346caeca22
--- /dev/null
+++ b/pkgs/by-name/pl/plant-it/package.nix
@@ -0,0 +1,49 @@
+{
+  maven,
+  jdk21_headless,
+  makeBinaryWrapper,
+  lib,
+  fetchFromGitHub,
+}:
+let
+  version = "0.10.0";
+in
+maven.buildMavenPackage {
+  pname = "plant-it";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "MDeLuise";
+    repo = "plant-it";
+    tag = version;
+    hash = "sha256-QnujZecUu7bzllSsrLH6hSZMaWeOUXBrSZ5rbT56pDM=";
+  };
+  sourceRoot = "source/backend";
+
+  mvnHash = "sha256-3YQOZMXMI6BrHkqud2OKColJWbDXfwnAwRifYxbleqI=";
+  nativeBuildInputs = [
+    makeBinaryWrapper
+  ];
+
+  patches = [ ./Remove-test-needing-internet-connection.patch ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm644 target/plant-it-*.jar $out/share/plant-it/plant-it.jar
+
+    makeBinaryWrapper ${jdk21_headless}/bin/java $out/bin/plant-it --add-flags "-jar $out/share/plant-it/plant-it.jar"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    changelog = "https://github.com/MDeLuise/plant-it/releases/tag/${version}";
+    description = "Self-hosted gardening companion application";
+    homepage = "https://plant-it.org";
+    maintainers = with lib.maintainers; [ epireyn ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.unix;
+    mainProgram = "plant-it";
+  };
+}
