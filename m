From: "Benjamin Levy" <7348004+io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mmj2: init at 2.5.2-unstable-2023-06-27
Date: Tue, 07 Nov 2023 03:20:16 +0000
Message-ID: <265991.patch.e7c21191edfd@nixpkgs.nixlore.dev>
In-Reply-To: <265991@nixpkgs.nixlore.dev>
References: <265991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265991/commits/e7c21191edfd80a4dc2d9a59161979f88d816fc7
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix  |  5 +++
 pkgs/by-name/mm/mmj2/package.nix | 60 ++++++++++++++++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/mm/mmj2/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 209b43d6be8a..a60c99e48ad9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9593,6 +9593,11 @@
     githubId = 88038050;
     name = "Souvik Sen";
   };
+  io12 = {
+    github = "io12";
+    githubId = 7348004;
+    name = "Benjamin Levy";
+  };
   iogamaster = {
     email = "iogamastercode+nixpkgs@gmail.com";
     name = "IogaMaster";
diff --git a/pkgs/by-name/mm/mmj2/package.nix b/pkgs/by-name/mm/mmj2/package.nix
new file mode 100644
index 000000000000..90bffe0b6916
--- /dev/null
+++ b/pkgs/by-name/mm/mmj2/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  maven,
+  fetchFromGitHub,
+  jre,
+  makeWrapper,
+}:
+
+let
+  lastVersion = "2.5.2";
+
+in
+maven.buildMavenPackage {
+  pname = "mmj2";
+
+  # The latest stable version is from 2017 and doesn't include the mmj2jar/mmj2
+  # wrapper script, so use the unstable one for now
+  version = "${lastVersion}-unstable-2023-06-27";
+
+  src = fetchFromGitHub {
+    owner = "digama0";
+    repo = "mmj2";
+    fetchSubmodules = true;
+    rev = "1cd95c1fe4435899c8575644fccb412dd77d79e4";
+    hash = "sha256-WYBrLY04+bJGzjRMs8LgHnI6lMRhQKyz15DIoLeiE2s=";
+  };
+
+  mvnHash = "sha256-fu/q6CTvSllrfgnKNX6aIuPO65H/q0IPCHFuWmOFOvM=";
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    runHook preInstall
+
+    local jar=$out/share/$pname/$pname.jar
+    local bin=$out/bin/$pname
+    install -Dm644 target/$pname-${lastVersion}-SNAPSHOT-jar-with-dependencies.jar $jar
+    install -Dm744 mmj2jar/$pname $bin
+    wrapProgram $bin \
+      --set MMJ2_JAR $jar \
+      --set JAVA ${jre}/bin/java
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "GUI Proof Assistant for the Metamath project";
+    longDescription = ''
+      mmj2 is a proof assistant for the Metamath language. Metamath is a
+      language that lets you express mathematical axioms and theorems. The proof
+      assistant includes a GUI for creating proofs, proof verification tools,
+      and grammatical/syntax analysis.
+    '';
+    homepage = "https://github.com/digama0/mmj2";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ io12 ];
+    platforms = platforms.linux;
+    mainProgram = "mmj2";
+  };
+}
