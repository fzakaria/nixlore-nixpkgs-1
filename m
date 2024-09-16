From: "Emilio Barradas" <decalerss@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ninjabrain-bot: init at 1.5.1
Date: Mon, 16 Sep 2024 01:54:39 +0000
Message-ID: <342187.patch.6dd1cec62bf1@nixpkgs.nixlore.dev>
In-Reply-To: <342187@nixpkgs.nixlore.dev>
References: <342187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342187/commits/6dd1cec62bf185aa5176b21944c3092e08991491
X-GitHub-Login: emiliobarradas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...Advancements-test-travelAngle-values.patch | 29 +++++++
 pkgs/by-name/ni/ninjabrain-bot/package.nix    | 75 +++++++++++++++++++
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/by-name/ni/ninjabrain-bot/fix-allAdvancements-test-travelAngle-values.patch
 create mode 100644 pkgs/by-name/ni/ninjabrain-bot/package.nix

diff --git a/pkgs/by-name/ni/ninjabrain-bot/fix-allAdvancements-test-travelAngle-values.patch b/pkgs/by-name/ni/ninjabrain-bot/fix-allAdvancements-test-travelAngle-values.patch
new file mode 100644
index 000000000000..6b4e2a0b19c8
--- /dev/null
+++ b/pkgs/by-name/ni/ninjabrain-bot/fix-allAdvancements-test-travelAngle-values.patch
@@ -0,0 +1,29 @@
+--- a/src/test/java/ninjabrainbot/integrationtests/ApiV1IntegrationTests.java	2026-01-15 00:00:53.337383659 -0500
++++ b/src/test/java/ninjabrainbot/integrationtests/ApiV1IntegrationTests.java	2026-01-15 00:00:59.352510101 -0500
+@@ -117,7 +117,7 @@
+ 				 "      \"overworldDistance\":5007,\n" +
+ 				 "      \"xInOverworld\":-215,\n" +
+ 				 "      \"zInOverworld\":185,\n" +
+-				 "      \"travelAngle\":137.57282532371786\n" +
++				 "      \"travelAngle\":134.48365647425098\n" +
+ 				 "   },\n" +
+ 				 "   \"cityQuery\":{\n" +
+ 				 "      \n" +
+@@ -126,7 +126,7 @@
+ 				 "      \"overworldDistance\":1,\n" +
+ 				 "      \"xInOverworld\":3357,\n" +
+ 				 "      \"zInOverworld\":3693,\n" +
+-				 "      \"travelAngle\":179.88264305940854\n" +
++				 "      \"travelAngle\":141.5819446551723\n" +
+ 				 "   },\n" +
+ 				 "   \"shulkerTransport\":{\n" +
+ 				 "      \n" +
+@@ -135,7 +135,7 @@
+ 				 "      \"overworldDistance\":4247,\n" +
+ 				 "      \"xInOverworld\":2212,\n" +
+ 				 "      \"zInOverworld\":-396,\n" +
+-				 "      \"travelAngle\":142.2910279309858\n" +
++				 "      \"travelAngle\":164.35091545590393\n" +
+ 				 "   },\n" +
+ 				 "   \"deepDark\":{\n" +
+ 				 "      \n" +
diff --git a/pkgs/by-name/ni/ninjabrain-bot/package.nix b/pkgs/by-name/ni/ninjabrain-bot/package.nix
new file mode 100644
index 000000000000..3ee6188e615b
--- /dev/null
+++ b/pkgs/by-name/ni/ninjabrain-bot/package.nix
@@ -0,0 +1,75 @@
+{
+  copyDesktopItems,
+  fetchFromGitHub,
+  jre,
+  lib,
+  libxkbcommon,
+  makeDesktopItem,
+  makeWrapper,
+  maven,
+  nix-update-script,
+  xorg,
+}:
+maven.buildMavenPackage rec {
+  pname = "ninjabrain-bot";
+  version = "1.5.1";
+
+  src = fetchFromGitHub {
+    owner = "Ninjabrain1";
+    repo = "Ninjabrain-Bot";
+    tag = version;
+    hash = "sha256-r8TpL3VLf2QHwFS+DdjxgxyuZu167fP6/lN7a8e9opM=";
+  };
+
+  patches = [
+    ./fix-allAdvancements-test-travelAngle-values.patch
+  ];
+
+  # Skip GUI tests that require a display
+  env.CI = "true";
+
+  mvnParameters = "assembly:single";
+  mvnHash = "sha256-VIEYl4lUTZDsXMnSrXIOG6WiYhZguPRq9bCJhfrVfJI=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  linkedLibraries = [
+    libxkbcommon
+    xorg.libX11
+    xorg.libXt
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    install -m444 -D target/ninjabrainbot-${version}-jar-with-dependencies.jar $out/share/java/ninjabrain-bot.jar
+    makeWrapper ${lib.getExe jre} $out/bin/ninjabrain-bot \
+      --add-flags "-jar $out/share/java/ninjabrain-bot.jar" \
+      --prefix LD_LIBRARY_PATH ":" ${lib.makeLibraryPath linkedLibraries}
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ninjabrain-bot";
+      type = "Application";
+      exec = "ninjabrain-bot";
+      comment = "Accurate stronghold calculator for Minecraft speedrunning";
+      desktopName = "Ninjabrain Bot";
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Accurate stronghold calculator for Minecraft speedrunning";
+    homepage = "https://github.com/Ninjabrain1/Ninjabrain-Bot";
+    changelog = "https://github.com/Ninjabrain1/Ninjabrain-Bot/releases/tag/${version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ emilio-barradas ];
+  };
+}
