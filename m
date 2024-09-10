From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkWrapper: init function to generate a wrapper to a dummy script that just runs the arguments
Date: Tue, 10 Sep 2024 01:39:27 +0000
Message-ID: <340902.patch.102522acf270@nixpkgs.nixlore.dev>
In-Reply-To: <340902@nixpkgs.nixlore.dev>
References: <340902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340902/commits/102522acf270c14a01bab63458770c091feafb64
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: lucasew <lucas59356@gmail.com>
---
 pkgs/build-support/make-wrapper.nix | 35 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  3 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/build-support/make-wrapper.nix

diff --git a/pkgs/build-support/make-wrapper.nix b/pkgs/build-support/make-wrapper.nix
new file mode 100644
index 000000000000..987b174dbe76
--- /dev/null
+++ b/pkgs/build-support/make-wrapper.nix
@@ -0,0 +1,35 @@
+{
+  makeWrapper,
+  runCommand,
+  writeShellScript,
+}:
+
+name: extras: makeWrapperArgs:
+runCommand name
+  {
+    inherit makeWrapperArgs;
+
+    nativeBuildInputs = [ makeWrapper ] ++ extras;
+
+    payload = writeShellScript "execute" ''
+      exec "$@"
+    '';
+
+    dontWrapGApps = true;
+    dontWrapQtApps = true;
+
+  }
+  ''
+    [[ -v gappsWrapperArgs ]] && makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+    [[ -v qtWrapperArgs ]] &&  makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    mkdir -p $out/bin
+    echo makeWrapper args:
+    _makeWrapperArgs=()
+    for arg in "''${makeWrapperArgs[@]}"; do
+      if [ ! -z "$arg" ]; then
+        echo arg: $arg
+        _makeWrapperArgs+=("$arg")
+      fi
+    done
+    makeWrapper $payload $out/bin/$name "''${_makeWrapperArgs[@]}"
+  ''
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0401e964f626..5b06052c978b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16352,6 +16352,9 @@ with pkgs;
     inherit bintools libc;
   } // extraArgs; in self);
 
+
+  mkWrapper = callPackage ../build-support/make-wrapper.nix {};
+
   yaml-language-server = callPackage  ../development/tools/language-servers/yaml-language-server { };
 
   # prolog
