From: "xdHampus" <16954508+xdHampus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exam-monitor: init at 24044
Date: Tue, 27 Feb 2024 00:17:32 +0000
Message-ID: <291708.patch.8dc1cadca9a0@nixpkgs.nixlore.dev>
In-Reply-To: <291708@nixpkgs.nixlore.dev>
References: <291708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291708/commits/8dc1cadca9a0a172e5cb6d2a7e0905f60d161fed
X-GitHub-Login: xdHampus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exam-monitor/package.nix | 32 ++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ex/exam-monitor/package.nix

diff --git a/pkgs/by-name/ex/exam-monitor/package.nix b/pkgs/by-name/ex/exam-monitor/package.nix
new file mode 100644
index 000000000000..e5b17d43d19d
--- /dev/null
+++ b/pkgs/by-name/ex/exam-monitor/package.nix
@@ -0,0 +1,32 @@
+{ lib, stdenv, fetchurl, makeWrapper, jre }:
+
+stdenv.mkDerivation rec {
+  pname = "exam-monitor";
+  version = "24044";
+
+  src = fetchurl {
+    url = "https://login.exammonitor.dk/exam.jar";
+    sha256 = "0kb07m1r8p71ipzvwv2armfm68g2pnbnf0m724ldwf0jk665x285";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    mkdir -p $out/share/java $out/bin
+    cp $src $out/share/java/exam.jar
+    makeWrapper ${jre}/bin/java $out/bin/exam-monitor \
+      --add-flags "-Dhttp.agent=EM/ -Dapple.eawt.quitStrategy=CLOSE_ALL_WINDOWS -Xms64m -Xmx512m -jar $out/share/java/exam.jar SDU"
+  '';
+
+  meta = with lib; {
+    homepage = "https://sdu.exammonitor.dk/";
+    description =
+      "A tool used for monitoring of students during exams at the University of Southern Denmark";
+    mainProgram = "exam-monitor";
+    platforms = platforms.unix;
+    license = licenses.unfree;
+    maintainers = with maintainers; [ xdhampus ];
+  };
+}
