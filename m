From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] micro-headless: init at 2.0.14
Date: Mon, 02 Sep 2024 18:14:21 +0000
Message-ID: <339075.patch.a96e739f4bf2@nixpkgs.nixlore.dev>
In-Reply-To: <339075@nixpkgs.nixlore.dev>
References: <339075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339075/commits/a96e739f4bf2295f5a5fccacd299ea594c283375
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/micro-headless/package.nix    |  88 +++++++++++++
 .../tests/_001-hello-expect/hello.tcl         |  13 ++
 .../tests/_001-hello-expect/package.nix       |  26 ++++
 .../mi/micro-headless/tests/version.nix       |   6 +
 pkgs/by-name/mi/micro/package.nix             | 119 ++++--------------
 .../micro/tests/_001-hello-expect/hello.tcl   |  13 --
 .../micro/tests/_001-hello-expect/package.nix |  26 ----
 pkgs/by-name/mi/micro/tests/version.nix       |   6 -
 8 files changed, 160 insertions(+), 137 deletions(-)
 create mode 100644 pkgs/by-name/mi/micro-headless/package.nix
 create mode 100644 pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/hello.tcl
 create mode 100644 pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/package.nix
 create mode 100644 pkgs/by-name/mi/micro-headless/tests/version.nix
 delete mode 100644 pkgs/by-name/mi/micro/tests/_001-hello-expect/hello.tcl
 delete mode 100644 pkgs/by-name/mi/micro/tests/_001-hello-expect/package.nix
 delete mode 100644 pkgs/by-name/mi/micro/tests/version.nix

diff --git a/pkgs/by-name/mi/micro-headless/package.nix b/pkgs/by-name/mi/micro-headless/package.nix
new file mode 100644
index 000000000000..bd883fd550ff
--- /dev/null
+++ b/pkgs/by-name/mi/micro-headless/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  buildGoModule,
+  fetchFromGitHub,
+  installShellFiles,
+  callPackage,
+}:
+
+let
+  self = buildGoModule {
+    pname = "micro-headless";
+    version = "2.0.14";
+
+    src = fetchFromGitHub {
+      owner = "zyedidia";
+      repo = "micro";
+      rev = "v${self.version}";
+      hash = "sha256-avLVl6mn0xKgIy0BNnPZ8ypQhn8Ivj7gTgWbebDSjt0=";
+    };
+
+    vendorHash = "sha256-ePhObvm3m/nT+7IyT0W6K+y+9UNkfd2kYjle2ffAd9Y=";
+
+    nativeBuildInputs = [
+      installShellFiles
+    ];
+
+    outputs = [
+      "out"
+      "man"
+    ];
+
+    subPackages = [ "cmd/micro" ];
+
+    ldflags =
+      let
+        t = "github.com/zyedidia/micro/v2/internal";
+      in
+      [
+        "-s"
+        "-w"
+        "-X ${t}/util.Version=${self.version}"
+        "-X ${t}/util.CommitHash=${self.src.rev}"
+      ];
+
+    strictDeps = true;
+
+    preBuild = ''
+      GOOS= GOARCH= go generate ./runtime
+    '';
+
+    postInstall = ''
+      installManPage assets/packaging/micro.1
+      install -Dm444 assets/packaging/micro.desktop $out/share/applications/micro.desktop
+      install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
+    '';
+
+    passthru = {
+      tests = lib.packagesFromDirectoryRecursive {
+        inherit callPackage;
+        directory = ./tests;
+      };
+    };
+
+    meta = {
+      homepage = "https://micro-editor.github.io";
+      changelog = "https://github.com/zyedidia/micro/releases/";
+      description = "Modern and intuitive terminal-based text editor";
+      longDescription = ''
+        micro is a terminal-based text editor that aims to be easy to use and
+        intuitive, while also taking advantage of the capabilities of modern
+        terminals.
+
+        As its name indicates, micro aims to be somewhat of a successor to the
+        nano editor by being easy to install and use. It strives to be enjoyable
+        as a full-time editor for people who prefer to work in a terminal, or
+        those who regularly edit files over SSH.
+      '';
+      license = lib.licenses.mit;
+      mainProgram = "micro";
+      maintainers = with lib.maintainers; [
+        AndersonTorres
+        pbsds
+      ];
+    };
+  };
+in
+self
diff --git a/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/hello.tcl b/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/hello.tcl
new file mode 100644
index 000000000000..d4280e4909b8
--- /dev/null
+++ b/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/hello.tcl
@@ -0,0 +1,13 @@
+spawn micro file.txt
+expect "file.txt"
+
+send "Hello world!"
+expect "Hello world!"
+
+# ctrl-q (exit)
+send "\021"
+
+expect "Save changes to file.txt before closing?"
+send "y"
+
+expect eof
diff --git a/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/package.nix b/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/package.nix
new file mode 100644
index 000000000000..7df82e1c6d5d
--- /dev/null
+++ b/pkgs/by-name/mi/micro-headless/tests/_001-hello-expect/package.nix
@@ -0,0 +1,26 @@
+{
+  expect,
+  micro-headless,
+  runCommand,
+}:
+
+let
+  expect-script = builtins.path {
+    name = "hello.tcl";
+    path = ./hello.tcl;
+  };
+in
+runCommand "micro-expect-hello-world"
+  {
+    nativeBuildInputs = [
+      expect
+      micro-headless
+    ];
+  }
+  # Micro needs a writable $HOME for throwing its configuration
+  ''
+    export HOME=$(pwd)
+    expect -f ${expect-script}
+    grep "Hello world!" file.txt
+    cat file.txt > $out
+  ''
diff --git a/pkgs/by-name/mi/micro-headless/tests/version.nix b/pkgs/by-name/mi/micro-headless/tests/version.nix
new file mode 100644
index 000000000000..6a1d2f219f17
--- /dev/null
+++ b/pkgs/by-name/mi/micro-headless/tests/version.nix
@@ -0,0 +1,6 @@
+{ micro-headless, testers }:
+
+testers.testVersion {
+  package = micro-headless;
+  command = "micro -version";
+}
diff --git a/pkgs/by-name/mi/micro/package.nix b/pkgs/by-name/mi/micro/package.nix
index e7c25d77bc40..f232271e26cd 100644
--- a/pkgs/by-name/mi/micro/package.nix
+++ b/pkgs/by-name/mi/micro/package.nix
@@ -1,13 +1,12 @@
 {
   lib,
   stdenv,
-  buildGoModule,
-  fetchFromGitHub,
-  installShellFiles,
-  callPackage,
+  micro-headless,
   wl-clipboard,
   xclip,
+  symlinkJoin,
   makeWrapper,
+
   # Boolean flags
   withXclip ? stdenv.isLinux,
   withWlClipboard ?
@@ -25,93 +24,29 @@
 }:
 
 let
-  self = buildGoModule {
-    pname = "micro";
-    version = "2.0.14";
-
-    src = fetchFromGitHub {
-      owner = "zyedidia";
-      repo = "micro";
-      rev = "v${self.version}";
-      hash = "sha256-avLVl6mn0xKgIy0BNnPZ8ypQhn8Ivj7gTgWbebDSjt0=";
-    };
-
-    vendorHash = "sha256-ePhObvm3m/nT+7IyT0W6K+y+9UNkfd2kYjle2ffAd9Y=";
-
-    nativeBuildInputs = [
-      installShellFiles
-      makeWrapper
-    ];
-
-    outputs = [
-      "out"
-      "man"
-    ];
-
-    subPackages = [ "cmd/micro" ];
-
-    ldflags =
-      let
-        t = "github.com/zyedidia/micro/v2/internal";
-      in
-      [
-        "-s"
-        "-w"
-        "-X ${t}/util.Version=${self.version}"
-        "-X ${t}/util.CommitHash=${self.src.rev}"
-      ];
-
-    strictDeps = true;
-
-    preBuild = ''
-      GOOS= GOARCH= go generate ./runtime
-    '';
+  clipboardPackages =
+    lib.optionals withXclip [ xclip ]
+    ++ lib.optionals withWlClipboard [ wl-clipboard ];
+in
 
-    postInstall = ''
-      installManPage assets/packaging/micro.1
-      install -Dm444 assets/packaging/micro.desktop $out/share/applications/micro.desktop
-      install -Dm644 assets/micro-logo-mark.svg $out/share/icons/hicolor/scalable/apps/micro.svg
+symlinkJoin rec {
+  pname = "micro";
+  inherit (micro-headless) version outputs meta;
+  name = "${pname}-${version}";
+
+  paths = [ micro-headless ];
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild =
+    lib.concatLines (
+      lib.forEach (lib.remove "out" micro-headless.outputs) (
+        output: "ln -s --no-target-directory ${micro-headless.${output}} \$${output}"
+      )
+    )
+    + lib.optionalString (clipboardPackages != [ ]) ''
+      rm $out/bin/micro
+      makeWrapper ${micro-headless}/bin/micro $out/bin/micro \
+        --prefix PATH : "${lib.makeBinPath clipboardPackages}"
     '';
-
-    postFixup =
-      let
-        clipboardPackages =
-          lib.optionals withXclip [ xclip ]
-          ++ lib.optionals withWlClipboard [ wl-clipboard ];
-      in
-      lib.optionalString (withXclip || withWlClipboard) ''
-        wrapProgram "$out/bin/micro" \
-                  --prefix PATH : "${lib.makeBinPath clipboardPackages}"
-      '';
-
-    passthru = {
-      tests = lib.packagesFromDirectoryRecursive {
-        inherit callPackage;
-        directory = ./tests;
-      };
-    };
-
-    meta = {
-      homepage = "https://micro-editor.github.io";
-      changelog = "https://github.com/zyedidia/micro/releases/";
-      description = "Modern and intuitive terminal-based text editor";
-      longDescription = ''
-        micro is a terminal-based text editor that aims to be easy to use and
-        intuitive, while also taking advantage of the capabilities of modern
-        terminals.
-
-        As its name indicates, micro aims to be somewhat of a successor to the
-        nano editor by being easy to install and use. It strives to be enjoyable
-        as a full-time editor for people who prefer to work in a terminal, or
-        those who regularly edit files over SSH.
-      '';
-      license = lib.licenses.mit;
-      mainProgram = "micro";
-      maintainers = with lib.maintainers; [
-        AndersonTorres
-        pbsds
-      ];
-    };
-  };
-in
-self
+}
diff --git a/pkgs/by-name/mi/micro/tests/_001-hello-expect/hello.tcl b/pkgs/by-name/mi/micro/tests/_001-hello-expect/hello.tcl
deleted file mode 100644
index d4280e4909b8..000000000000
--- a/pkgs/by-name/mi/micro/tests/_001-hello-expect/hello.tcl
+++ /dev/null
@@ -1,13 +0,0 @@
-spawn micro file.txt
-expect "file.txt"
-
-send "Hello world!"
-expect "Hello world!"
-
-# ctrl-q (exit)
-send "\021"
-
-expect "Save changes to file.txt before closing?"
-send "y"
-
-expect eof
diff --git a/pkgs/by-name/mi/micro/tests/_001-hello-expect/package.nix b/pkgs/by-name/mi/micro/tests/_001-hello-expect/package.nix
deleted file mode 100644
index 26a23ab9b5df..000000000000
--- a/pkgs/by-name/mi/micro/tests/_001-hello-expect/package.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{
-  expect,
-  micro,
-  runCommand,
-}:
-
-let
-  expect-script = builtins.path {
-    name = "hello.tcl";
-    path = ./hello.tcl;
-  };
-in
-runCommand "micro-expect-hello-world"
-  {
-    nativeBuildInputs = [
-      expect
-      micro
-    ];
-  }
-  # Micro needs a writable $HOME for throwing its configuration
-  ''
-    export HOME=$(pwd)
-    expect -f ${expect-script}
-    grep "Hello world!" file.txt
-    cat file.txt > $out
-  ''
diff --git a/pkgs/by-name/mi/micro/tests/version.nix b/pkgs/by-name/mi/micro/tests/version.nix
deleted file mode 100644
index 14d63a3a450b..000000000000
--- a/pkgs/by-name/mi/micro/tests/version.nix
+++ /dev/null
@@ -1,6 +0,0 @@
-{ micro, testers }:
-
-testers.testVersion {
-  package = micro;
-  command = "micro -version";
-}
