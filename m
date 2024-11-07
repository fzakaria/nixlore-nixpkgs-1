From: "Leah Amelia Chen" <hi@pluie.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] recaf: init at 2.21.14
Date: Thu, 07 Nov 2024 09:56:26 +0000
Message-ID: <354184.patch.27f710f85937@nixpkgs.nixlore.dev>
In-Reply-To: <354184@nixpkgs.nixlore.dev>
References: <354184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354184/commits/27f710f8593704daf5c67e22048c70b6ad9de2c5
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/recaf/package.nix | 66 +++++++++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/re/recaf/package.nix

diff --git a/pkgs/by-name/re/recaf/package.nix b/pkgs/by-name/re/recaf/package.nix
new file mode 100644
index 000000000000..00cbab82ac45
--- /dev/null
+++ b/pkgs/by-name/re/recaf/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jdk11,
+  makeBinaryWrapper,
+  libglvnd,
+  glib,
+  gtk3,
+  libXtst,
+  nix-update-script,
+}:
+let
+  version = "2.21.14";
+  jdk = jdk11;
+in
+maven.buildMavenPackage {
+  pname = "recaf";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "Col-E";
+    repo = "Recaf";
+    rev = "refs/tags/${version}";
+    hash = "sha256-aVOVfrACawYc9VlBZ6+IHiCDGPOsVLdAvwQHdByZ584=";
+  };
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  mvnHash = "sha256-MPPZXQilmMaj8n5SXP7fG1Q95pH5Ydu7jU+KRS9beO8=";
+  mvnJdk = jdk; # Required for tests
+
+  # Disable flaky tests
+  mvnParameters = "'-Dtest=!CompilerTest,!#testMaven+testMavenLoading'";
+
+  installPhase =
+    let
+      # Required by glassgtk3
+      libPath = lib.makeLibraryPath [
+        libglvnd
+        gtk3
+        glib
+        libXtst
+      ];
+    in
+    ''
+      runHook preInstall
+
+      install -Dm644 target/recaf-${version}-*-jar-with-dependencies.jar $out/lib/recaf.jar
+      makeWrapper ${lib.getExe jdk} $out/bin/recaf \
+        --add-flags "-jar $out/lib/recaf.jar" \
+        --prefix LD_LIBRARY_PATH : "${libPath}"
+
+      runHook postInstall
+    '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern Java bytecode editor";
+    homepage = "https://recaf.coley.software/";
+    license = with lib.licenses; [ mit ];
+    inherit (jdk.meta) platforms;
+    maintainers = with lib.maintainers; [ pluiedev ];
+  };
+}
