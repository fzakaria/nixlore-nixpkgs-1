From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] megabasterd: init at 8.22
Date: Tue, 28 Jan 2025 11:53:45 +0000
Message-ID: <377541.patch.2270367e03e6@nixpkgs.nixlore.dev>
In-Reply-To: <377541@nixpkgs.nixlore.dev>
References: <377541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377541/commits/2270367e03e69c05960253cfbd7bf7bd3d0b1158
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/megabasterd/package.nix | 48 +++++++++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/me/megabasterd/package.nix

diff --git a/pkgs/by-name/me/megabasterd/package.nix b/pkgs/by-name/me/megabasterd/package.nix
new file mode 100644
index 000000000000..573aafed22a6
--- /dev/null
+++ b/pkgs/by-name/me/megabasterd/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  fetchFromGitHub,
+  jre,
+  makeWrapper,
+  maven,
+}:
+let
+  version = "8.22";
+in
+maven.buildMavenPackage {
+  pname = "megabasterd";
+  inherit version;
+
+  src = fetchFromGitHub {
+    owner = "tonikelope";
+    repo = "megabasterd";
+    tag = "v${version}";
+    hash = "sha256-dkxIbQCnOnZ3tbqijqlRhEtEJ4q1ksot5n0gJ7HvsgI=";
+  };
+
+  mvnHash = "sha256-b7+17CXmBB65fMG472FPjOvr+9nAsUurdBC/7esalCE=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    jar_filename=MegaBasterd-${version}-jar-with-dependencies.jar
+
+    mkdir -p $out/bin $out/share/megabasterd
+    install -Dm644 target/$jar_filename $out/share/megabasterd
+
+    makeWrapper ${jre}/bin/java $out/bin/megabasterd \
+      --add-flags "-jar $out/share/megabasterd/$jar_filename"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Yet another unofficial (and ugly) cross-platform MEGA downloader/uploader/streaming suite";
+    homepage = "https://github.com/tonikelope/megabasterd";
+    changelog = "https://github.com/tonikelope/megabasterd/releases";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ theobori ];
+    mainProgram = "megabasterd";
+  };
+}
