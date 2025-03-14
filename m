From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] nixosTests.xxh: migrate to runTest
Date: Fri, 14 Mar 2025 22:39:47 +0000
Message-ID: <389964.patch.7c1bc83f5646@nixpkgs.nixlore.dev>
In-Reply-To: <389964@nixpkgs.nixlore.dev>
References: <389964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389964/commits/7c1bc83f5646cded9dd683370a74f9d126e1abde
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part Of #386873
---
 nixos/tests/all-tests.nix |   2 +-
 nixos/tests/xxh.nix       | 128 +++++++++++++++++++-------------------
 2 files changed, 64 insertions(+), 66 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 97c45e60c42c..86e33ce5b3d6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1297,7 +1297,7 @@ in {
   xscreensaver = handleTest ./xscreensaver.nix {};
   xss-lock = handleTest ./xss-lock.nix {};
   xterm = handleTest ./xterm.nix {};
-  xxh = handleTest ./xxh.nix {};
+  xxh = runTest ./xxh.nix;
   yabar = runTest ./yabar.nix;
   ydotool = handleTest ./ydotool.nix {};
   yggdrasil = runTest ./yggdrasil.nix;
diff --git a/nixos/tests/xxh.nix b/nixos/tests/xxh.nix
index 03273ad775b5..a3080bdaf4ef 100644
--- a/nixos/tests/xxh.nix
+++ b/nixos/tests/xxh.nix
@@ -1,76 +1,74 @@
-import ./make-test-python.nix (
-  { pkgs, lib, ... }:
+{ pkgs, lib, ... }:
 
-  let
-    inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
-    xxh-shell-zsh = pkgs.stdenv.mkDerivation {
-      pname = "xxh-shell-zsh";
-      version = "";
-      src = pkgs.fetchFromGitHub {
-        owner = "xxh";
-        repo = "xxh-shell-zsh";
-        # gets rarely updated, we can then just replace the hash
-        rev = "91e1f84f8d6e0852c3235d4813f341230cac439f";
-        sha256 = "sha256-Y1FrIRxTd0yooK+ZzKcCd6bLSy5E2fRXYAzrIsm7rIc=";
-      };
+let
+  inherit (import ./ssh-keys.nix pkgs) snakeOilPrivateKey snakeOilPublicKey;
+  xxh-shell-zsh = pkgs.stdenv.mkDerivation {
+    pname = "xxh-shell-zsh";
+    version = "";
+    src = pkgs.fetchFromGitHub {
+      owner = "xxh";
+      repo = "xxh-shell-zsh";
+      # gets rarely updated, we can then just replace the hash
+      rev = "91e1f84f8d6e0852c3235d4813f341230cac439f";
+      sha256 = "sha256-Y1FrIRxTd0yooK+ZzKcCd6bLSy5E2fRXYAzrIsm7rIc=";
+    };
 
-      postPatch = ''
-        substituteInPlace build.sh \
-          --replace "echo Install wget or curl" "cp ${zsh-portable-binary} zsh-5.8-linux-x86_64.tar.gz" \
-          --replace "command -v curl" "command -v this-should-not-trigger"
-      '';
+    postPatch = ''
+      substituteInPlace build.sh \
+        --replace "echo Install wget or curl" "cp ${zsh-portable-binary} zsh-5.8-linux-x86_64.tar.gz" \
+        --replace "command -v curl" "command -v this-should-not-trigger"
+    '';
 
-      installPhase = ''
-        mkdir -p $out
-        mv * $out/
-      '';
-    };
+    installPhase = ''
+      mkdir -p $out
+      mv * $out/
+    '';
+  };
 
-    zsh-portable-binary = pkgs.fetchurl {
-      # kept in sync with https://github.com/xxh/xxh-shell-zsh/tree/master/build.sh#L27
-      url = "https://github.com/romkatv/zsh-bin/releases/download/v3.0.1/zsh-5.8-linux-x86_64.tar.gz";
-      sha256 = "sha256-i8flMd2Isc0uLoeYQNDnOGb/kK3oTFVqQgIx7aOAIIo=";
-    };
-  in
-  {
-    name = "xxh";
-    meta = with lib.maintainers; {
-      maintainers = [ lom ];
-    };
+  zsh-portable-binary = pkgs.fetchurl {
+    # kept in sync with https://github.com/xxh/xxh-shell-zsh/tree/master/build.sh#L27
+    url = "https://github.com/romkatv/zsh-bin/releases/download/v3.0.1/zsh-5.8-linux-x86_64.tar.gz";
+    sha256 = "sha256-i8flMd2Isc0uLoeYQNDnOGb/kK3oTFVqQgIx7aOAIIo=";
+  };
+in
+{
+  name = "xxh";
+  meta = with lib.maintainers; {
+    maintainers = [ lom ];
+  };
 
-    nodes = {
-      server =
-        { ... }:
-        {
-          services.openssh.enable = true;
-          users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
-        };
+  nodes = {
+    server =
+      { ... }:
+      {
+        services.openssh.enable = true;
+        users.users.root.openssh.authorizedKeys.keys = [ snakeOilPublicKey ];
+      };
 
-      client =
-        { ... }:
-        {
-          programs.zsh.enable = true;
-          users.users.root.shell = pkgs.zsh;
-          environment.systemPackages = with pkgs; [
-            xxh
-            git
-          ];
-        };
-    };
+    client =
+      { ... }:
+      {
+        programs.zsh.enable = true;
+        users.users.root.shell = pkgs.zsh;
+        environment.systemPackages = with pkgs; [
+          xxh
+          git
+        ];
+      };
+  };
 
-    testScript = ''
-      start_all()
+  testScript = ''
+    start_all()
 
-      client.succeed("mkdir -m 700 /root/.ssh")
+    client.succeed("mkdir -m 700 /root/.ssh")
 
-      client.succeed(
-         "cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa"
-      )
-      client.succeed("chmod 600 /root/.ssh/id_ecdsa")
+    client.succeed(
+       "cat ${snakeOilPrivateKey} > /root/.ssh/id_ecdsa"
+    )
+    client.succeed("chmod 600 /root/.ssh/id_ecdsa")
 
-      server.wait_for_unit("sshd")
+    server.wait_for_unit("sshd")
 
-      client.succeed("xxh server -i /root/.ssh/id_ecdsa +hc \'echo $0\' +i +s zsh +I xxh-shell-zsh+path+${xxh-shell-zsh} | grep -Fq '/root/.xxh/.xxh/shells/xxh-shell-zsh/build/zsh-bin/bin/zsh'")
-    '';
-  }
-)
+    client.succeed("xxh server -i /root/.ssh/id_ecdsa +hc \'echo $0\' +i +s zsh +I xxh-shell-zsh+path+${xxh-shell-zsh} | grep -Fq '/root/.xxh/.xxh/shells/xxh-shell-zsh/build/zsh-bin/bin/zsh'")
+  '';
+}
