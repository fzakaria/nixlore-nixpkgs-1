From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] youtube2webpage: init at unstable-2023-11-09
Date: Sun, 19 Nov 2023 09:48:58 +0000
Message-ID: <268480.patch.d2dd53ff4a67@nixpkgs.nixlore.dev>
In-Reply-To: <268480@nixpkgs.nixlore.dev>
References: <268480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268480/commits/d2dd53ff4a67b655ba3b61785f1489bf208b5318
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/yo/youtube2webpage/package.nix | 65 +++++++++++++++++++++
 1 file changed, 65 insertions(+)
 create mode 100644 pkgs/by-name/yo/youtube2webpage/package.nix

diff --git a/pkgs/by-name/yo/youtube2webpage/package.nix b/pkgs/by-name/yo/youtube2webpage/package.nix
new file mode 100644
index 000000000000..e094abc14e16
--- /dev/null
+++ b/pkgs/by-name/yo/youtube2webpage/package.nix
@@ -0,0 +1,65 @@
+{ lib
+, stdenv
+, perl
+, fetchFromGitHub
+, yt-dlp
+, ffmpeg
+, makeWrapper
+}:
+
+let
+  mainProgram = "yt-to-webpage.pl";
+  src = fetchFromGitHub {
+    owner = "obra";
+    repo = "Youtube2Webpage";
+    rev = "d39458fafc35ed288699a3bf65321eaacb46f4cc";
+    hash = "sha256-u+bMY2J/IpvMrBhZzv1MN0LDaomD7qGy3RoiNEFo6Ow=";
+  };
+in
+
+stdenv.mkDerivation {
+  pname = "youtube2webpage";
+  version = "unstable-2023-11-09";
+  inherit src;
+
+  dontBuild = true;
+
+  # add a line to the script that copies styles.css into the output
+  postPatch = ''
+    substituteInPlace ${mainProgram} \
+      --replace \
+        'mkdir($slug);' \
+        'mkdir($slug); use File::Copy; copy("'$out'/styles.css", $slug);'
+    patchShebangs ${mainProgram}
+  '';
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    perl
+    ffmpeg
+    yt-dlp
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    mv ${mainProgram} $out/bin/
+    chmod +x $out/bin/${mainProgram}
+    cp ${src}/styles.css $out
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    wrapProgram $out/bin/${mainProgram} --prefix PATH ":" ${ffmpeg}/bin:${yt-dlp}/bin
+  '';
+
+  meta = with lib; {
+    homepage = "https://github.com/obra/Youtube2Webpage";
+    description = "Turns a youtube video into a webpage with screenshots and subtitles.";
+    license = lib.licenses.mit;
+    inherit mainProgram;
+  };
+}
