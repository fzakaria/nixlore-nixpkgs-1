From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcviewer: init at 1.37-unreleased
Date: Fri, 22 Dec 2023 18:40:08 +0000
Message-ID: <276100.patch.80a0f81246ae@nixpkgs.nixlore.dev>
In-Reply-To: <276100@nixpkgs.nixlore.dev>
References: <276100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276100/commits/80a0f81246ae45b68a5f626edf9da97a58b0c1d1
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 1.36 was released 4 years ago so we opt for a more recent, unreleased version.
---
 pkgs/by-name/gc/gcviewer/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/gc/gcviewer/package.nix

diff --git a/pkgs/by-name/gc/gcviewer/package.nix b/pkgs/by-name/gc/gcviewer/package.nix
new file mode 100644
index 000000000000..07befec2edc8
--- /dev/null
+++ b/pkgs/by-name/gc/gcviewer/package.nix
@@ -0,0 +1,41 @@
+{ lib, fetchFromGitHub, git, maven, makeWrapper, temurin-jre-bin-17 }:
+let
+  jre = temurin-jre-bin-17;
+in
+maven.buildMavenPackage {
+  pname = "GCViewer";
+  version = "1.37-unreleased";
+  src = fetchFromGitHub {
+    owner = "chewiebug";
+    repo = "GCViewer";
+    rev = "af97692884ac918ccbdf7a123fa698460a1d397e";
+    hash = "sha256-o4TPerkcu1Um701IHqqRQr/eCjm+WUCbI0uZBlhCBis=";
+  }
+;
+  buildOffline = true;
+
+  mvnFetchExtraArgs = { buildInputs = [git]; };
+
+  mvnParameters = "-Dmaven.test.skip=true";
+
+  nativeBuildInputs = [ git makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin $out/share
+    jarfile=$(cd target && echo *.jar)
+    install -Dm644 "target/$jarfile" $out/share/
+    makeWrapper ${jre}/bin/java $out/bin/gcviewer \
+      --add-flags "-jar $out/share/$jarfile"
+  '';
+
+  mvnHash = "sha256-EpnpPNbTVFp2+iaisFG9VNkbMf5DuylO+YM2RIWfB8A=";
+
+  meta = with lib; {
+    description = "Analyse Java garbage collection log files";
+    homepage = "https://github.com/chewiebug/GCViewer";
+    license = licenses.lgpl2;
+    maintainers = teams.deshaw.members;
+    mainProgram = "gcviewer";
+  };
+}
+
