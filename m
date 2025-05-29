From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] writers: add write{Ysh,Osh}[Bin]
Date: Thu, 29 May 2025 00:58:21 +0000
Message-ID: <411937.patch.05556e30729f@nixpkgs.nixlore.dev>
In-Reply-To: <411937@nixpkgs.nixlore.dev>
References: <411937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411937/commits/05556e30729f56a647e72b64766829bab9c1f3c0
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds writers for the two Oils shells (from https://oils.pub/).
---
 pkgs/build-support/writers/scripts.nix | 158 +++++++++++++++++++++++++
 pkgs/build-support/writers/test.nix    |  36 ++++++
 2 files changed, 194 insertions(+)

diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index a1befd9aae6e..a612b145d2f1 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -1347,4 +1347,162 @@ rec {
   writeFSharp = makeFSharpWriter { };
 
   writeFSharpBin = name: writeFSharp "/bin/${name}";
+
+  /**
+    Like writeScript but the first line is a shebang to YSH
+
+    Can be called with or without extra arguments.
+
+    :::{.example}
+    ## `pkgs.writers.writeYsh` without arguments
+
+    ```nix
+    writeYsh "example" ''
+      echo hello world
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeYsh` with arguments
+
+    ```nix
+    writeYsh "example"
+    {
+      makeWrapperArgs = [
+        "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+      ];
+    }
+    ''
+      hello
+    ''
+    ```
+    :::
+  */
+  writeYsh =
+    let
+      commands = rec {
+        interpreter = lib.getExe' pkgs.oils-for-unix "ysh";
+        check = "${interpreter} -n"; # syntax check only
+      };
+
+    in
+    name: argsOrScript:
+    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // commands) name
+    else
+      makeScriptWriter commands name argsOrScript;
+
+  /**
+    Like writeScriptBin but the first line is a shebang to YSH
+
+    Can be called with or without extra arguments.
+
+    # Examples
+    :::{.example}
+    ## `pkgs.writers.writeYshBin` without arguments
+
+    ```nix
+    writeYshBin "example" ''
+      echo hello world
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeYshBin` with arguments
+
+    ```nix
+    writeYshBin "example"
+    {
+      makeWrapperArgs = [
+        "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+      ];
+    }
+    ''
+      hello
+    ''
+    ```
+    :::
+  */
+  writeYshBin = name: writeYsh "/bin/${name}";
+
+  /**
+    Like writeScript but the first line is a shebang to OSH
+
+    Can be called with or without extra arguments.
+
+    :::{.example}
+    ## `pkgs.writers.writeOsh` without arguments
+
+    ```nix
+    writeOsh "example" ''
+      echo hello world
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeOsh` with arguments
+
+    ```nix
+    writeOsh "example"
+    {
+      makeWrapperArgs = [
+        "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+      ];
+    }
+    ''
+      hello
+    ''
+    ```
+    :::
+  */
+  writeOsh =
+    let
+      commands = rec {
+        interpreter = lib.getExe' pkgs.oils-for-unix "osh";
+        check = "${interpreter} -n"; # syntax check only
+      };
+
+    in
+    name: argsOrScript:
+    if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
+      makeScriptWriter (argsOrScript // commands) name
+    else
+      makeScriptWriter commands name argsOrScript;
+
+  /**
+    Like writeScriptBin but the first line is a shebang to OSH
+
+    Can be called with or without extra arguments.
+
+    # Examples
+    :::{.example}
+    ## `pkgs.writers.writeOshBin` without arguments
+
+    ```nix
+    writeOshBin "example" ''
+      echo hello world
+    ''
+    ```
+    :::
+
+    :::{.example}
+    ## `pkgs.writers.writeOshBin` with arguments
+
+    ```nix
+    writeOshBin "example"
+    {
+      makeWrapperArgs = [
+        "--prefix" "PATH" ":" "${lib.makeBinPath [ pkgs.hello ]}"
+      ];
+    }
+    ''
+      hello
+    ''
+    ```
+    :::
+  */
+  writeOshBin = name: writeOsh "/bin/${name}";
 }
diff --git a/pkgs/build-support/writers/test.nix b/pkgs/build-support/writers/test.nix
index d0359bbc38dc..95b1e0b8d5eb 100644
--- a/pkgs/build-support/writers/test.nix
+++ b/pkgs/build-support/writers/test.nix
@@ -50,6 +50,10 @@ let
     writeText
     writeTOML
     writeYAML
+    writeYsh
+    writeYshBin
+    writeOsh
+    writeOshBin
     ;
 
   expectSuccess =
@@ -177,6 +181,22 @@ recurseIntoAttrs {
       ''
     );
 
+    ysh = expectSuccessBin (
+      writeYshBin "test-writers-ysh-bin" ''
+        if test "test" = "test" {
+          echo "success"
+        }
+      ''
+    );
+
+    osh = expectSuccessBin (
+      writeOshBin "test-writers-osh-bin" ''
+        if test "test" = "test"; then
+          echo "success"
+        fi
+      ''
+    );
+
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
     #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
@@ -348,6 +368,22 @@ recurseIntoAttrs {
       ''
     );
 
+    ysh = expectSuccess (
+      writeYsh "test-writers-ysh" ''
+        if test "test" = "test" {
+          echo "success"
+        }
+      ''
+    );
+
+    osh = expectSuccess (
+      writeOsh "test-writers-osh" ''
+        if test "test" = "test"; then
+          echo "success"
+        fi
+      ''
+    );
+
     # Commented out because of this issue: https://github.com/NixOS/nixpkgs/issues/39356
 
     #pypy2 = expectSuccessBin (writePyPy2Bin "test-writers-pypy2-bin" { libraries = [ pypy2Packages.enum ]; } ''
