From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] micro: migrate to by-name
Date: Mon, 29 Jul 2024 01:57:43 +0000
Message-ID: <330755.patch.5d44fba2d6fa@nixpkgs.nixlore.dev>
In-Reply-To: <330755@nixpkgs.nixlore.dev>
References: <330755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330755/commits/5d44fba2d6fa0012f2b27e65b3892c6f5e6e4f98
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/micro/default.nix   | 67 -------------------
 .../editors/micro/test-with-expect.nix        | 30 ---------
 pkgs/by-name/mi/micro/package.nix             | 67 +++++++++++++++++++
 pkgs/by-name/mi/micro/test-with-expect.nix    | 30 +++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 97 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/editors/micro/default.nix
 delete mode 100644 pkgs/applications/editors/micro/test-with-expect.nix
 create mode 100644 pkgs/by-name/mi/micro/package.nix
 create mode 100644 pkgs/by-name/mi/micro/test-with-expect.nix

diff --git a/pkgs/applications/editors/micro/default.nix b/pkgs/applications/editors/micro/default.nix
deleted file mode 100644
index beaf6791f842..000000000000
--- a/pkgs/applications/editors/micro/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{ lib
-, stdenv
-, buildGoModule
-, fetchFromGitHub
-, installShellFiles
-, callPackage
-, wl-clipboard
-, xclip
-, makeWrapper
-, withXclip ? true
-, withWlclip ? true
-}:
-let
-  clipboardPkgs = if stdenv.isLinux then
-    lib.optional withXclip xclip ++
-    lib.optional withWlclip wl-clipboard
-    else [ ];
-in
-buildGoModule rec {
-  pname = "micro";
-  version = "2.0.13";
-
-  src = fetchFromGitHub {
-    owner = "zyedidia";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-fe+7RkUwCveBk14bYzg5uLGOqTVVJsrqixBQhCS79hY=";
-  };
-
-  vendorHash = "sha256-ePhObvm3m/nT+7IyT0W6K+y+9UNkfd2kYjle2ffAd9Y=";
-
-  nativeBuildInputs = [ installShellFiles makeWrapper ];
-
-  subPackages = [ "cmd/micro" ];
-
-  ldflags = let t = "github.com/zyedidia/micro/v2/internal"; in [
-    "-s"
-    "-w"
-    "-X ${t}/util.Version=${version}"
-    "-X ${t}/util.CommitHash=${src.rev}"
-  ];
-
-  preBuild = ''
-    GOOS= GOARCH= go generate ./runtime
-  '';
-
-  postInstall = ''
-    installManPage assets/packaging/micro.1
-    install -Dm444 -t $out/share/applications assets/packaging/micro.desktop
-    install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
-  '';
-
-  postFixup = ''
-    wrapProgram "$out/bin/micro" \
-      --prefix PATH : "${lib.makeBinPath clipboardPkgs}"
-  '';
-
-  passthru.tests.expect = callPackage ./test-with-expect.nix { };
-
-  meta = with lib; {
-    homepage = "https://micro-editor.github.io";
-    description = "Modern and intuitive terminal-based text editor";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dtzWill ];
-    mainProgram = "micro";
-  };
-}
diff --git a/pkgs/applications/editors/micro/test-with-expect.nix b/pkgs/applications/editors/micro/test-with-expect.nix
deleted file mode 100644
index 8192f88487eb..000000000000
--- a/pkgs/applications/editors/micro/test-with-expect.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ micro, expect, runCommand, writeScript }:
-
-let expect-script = writeScript "expect-script" ''
-  #!${expect}/bin/expect -f
-
-  spawn micro file.txt
-  expect "file.txt"
-
-  send "Hello world!"
-  expect "Hello world!"
-
-  # Send ctrl-q (exit)
-  send "\021"
-
-  expect "Save changes to file.txt before closing?"
-  send "y"
-
-  expect eof
-''; in
-runCommand "micro-test-expect"
-{
-  nativeBuildInputs = [ micro expect ];
-  passthru = { inherit expect-script; };
-} ''
-  # Micro really wants a writable $HOME for its config directory.
-  export HOME=$(pwd)
-  expect -f ${expect-script}
-  grep "Hello world!" file.txt
-  touch $out
-''
diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
new file mode 100644
index 000000000000..beaf6791f842
--- /dev/null
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -0,0 +1,67 @@
+{ lib
+, stdenv
+, buildGoModule
+, fetchFromGitHub
+, installShellFiles
+, callPackage
+, wl-clipboard
+, xclip
+, makeWrapper
+, withXclip ? true
+, withWlclip ? true
+}:
+let
+  clipboardPkgs = if stdenv.isLinux then
+    lib.optional withXclip xclip ++
+    lib.optional withWlclip wl-clipboard
+    else [ ];
+in
+buildGoModule rec {
+  pname = "micro";
+  version = "2.0.13";
+
+  src = fetchFromGitHub {
+    owner = "zyedidia";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-fe+7RkUwCveBk14bYzg5uLGOqTVVJsrqixBQhCS79hY=";
+  };
+
+  vendorHash = "sha256-ePhObvm3m/nT+7IyT0W6K+y+9UNkfd2kYjle2ffAd9Y=";
+
+  nativeBuildInputs = [ installShellFiles makeWrapper ];
+
+  subPackages = [ "cmd/micro" ];
+
+  ldflags = let t = "github.com/zyedidia/micro/v2/internal"; in [
+    "-s"
+    "-w"
+    "-X ${t}/util.Version=${version}"
+    "-X ${t}/util.CommitHash=${src.rev}"
+  ];
+
+  preBuild = ''
+    GOOS= GOARCH= go generate ./runtime
+  '';
+
+  postInstall = ''
+    installManPage assets/packaging/micro.1
+    install -Dm444 -t $out/share/applications assets/packaging/micro.desktop
+    install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/micro" \
+      --prefix PATH : "${lib.makeBinPath clipboardPkgs}"
+  '';
+
+  passthru.tests.expect = callPackage ./test-with-expect.nix { };
+
+  meta = with lib; {
+    homepage = "https://micro-editor.github.io";
+    description = "Modern and intuitive terminal-based text editor";
+    license = licenses.mit;
+    maintainers = with maintainers; [ dtzWill ];
+    mainProgram = "micro";
+  };
+}
diff --git a/pkgs/by-name/mi/micro/test-with-expect.nix b/pkgs/by-name/mi/micro/test-with-expect.nix
new file mode 100644
index 000000000000..8192f88487eb
--- /dev/null
+++ b/pkgs/by-name/mi/micro/test-with-expect.nix
@@ -0,0 +1,30 @@
+{ micro, expect, runCommand, writeScript }:
+
+let expect-script = writeScript "expect-script" ''
+  #!${expect}/bin/expect -f
+
+  spawn micro file.txt
+  expect "file.txt"
+
+  send "Hello world!"
+  expect "Hello world!"
+
+  # Send ctrl-q (exit)
+  send "\021"
+
+  expect "Save changes to file.txt before closing?"
+  send "y"
+
+  expect eof
+''; in
+runCommand "micro-test-expect"
+{
+  nativeBuildInputs = [ micro expect ];
+  passthru = { inherit expect-script; };
+} ''
+  # Micro really wants a writable $HOME for its config directory.
+  export HOME=$(pwd)
+  expect -f ${expect-script}
+  grep "Hello world!" file.txt
+  touch $out
+''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bff116702190..a314941ac233 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -32814,8 +32814,6 @@ with pkgs;
 
   mythtv = libsForQt5.callPackage ../applications/video/mythtv { };
 
-  micro = callPackage ../applications/editors/micro { };
-
   mle = callPackage ../applications/editors/mle { };
 
   namaka = callPackage ../development/tools/misc/namaka { };
