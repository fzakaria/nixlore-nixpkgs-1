From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/35] tmux-cssh: move to by-name
Date: Thu, 25 Jul 2024 20:40:01 +0000
Message-ID: <329997.patch.1efdf8162a73@nixpkgs.nixlore.dev>
In-Reply-To: <329997@nixpkgs.nixlore.dev>
References: <329997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329997/commits/1efdf8162a7393d05cdc778a8d2ab39551cc20d4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmux-cssh/package.nix | 43 +++++++++++++++++++++++++++
 pkgs/tools/misc/tmux-cssh/default.nix | 43 ---------------------------
 pkgs/top-level/all-packages.nix       |  2 --
 3 files changed, 43 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/tm/tmux-cssh/package.nix
 delete mode 100644 pkgs/tools/misc/tmux-cssh/default.nix

diff --git a/pkgs/by-name/tm/tmux-cssh/package.nix b/pkgs/by-name/tm/tmux-cssh/package.nix
new file mode 100644
index 000000000000..7da4293dc0c8
--- /dev/null
+++ b/pkgs/by-name/tm/tmux-cssh/package.nix
@@ -0,0 +1,43 @@
+{ lib, stdenv, fetchFromGitHub, makeWrapper, tmux }:
+
+stdenv.mkDerivation {
+  pname = "tmux-cssh";
+  version = "unstable-2015-10-15";
+
+  src = fetchFromGitHub {
+    owner = "dennishafemann";
+    repo = "tmux-cssh";
+    rev = "21750733c5b6fa2fe23b9e50ce69d8564f2f742a";
+    sha256 = "473e27f3b69864b905d1340d97917cd202705c761611eb3aec4c24521f69b52c";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp tmux-cssh $out/bin/tmux-cssh
+    wrapProgram $out/bin/tmux-cssh --suffix PATH : ${tmux}/bin
+  '';
+
+  meta = {
+    homepage = "https://github.com/dennishafemann/tmux-cssh";
+    description = "SSH to multiple hosts at the same time using tmux";
+
+    longDescription =
+      ''
+      tmux is a terminal multiplexer, like e.g. screen, which gives you a
+      possibility to use multiple virtual terminal session within one real
+      terminal session. tmux-cssh (tmux-cluster-ssh) sets a comfortable and
+      easy to use functionality, clustering and synchronizing virtual
+      tmux-sessions, on top of tmux. No need for a x-server or x-forwarding.
+      tmux-cssh works just with tmux and in an low-level terminal-environment,
+      like most server do.
+      '';
+
+    license = lib.licenses.asl20;
+
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ zimbatm ];
+    mainProgram = "tmux-cssh";
+  };
+}
diff --git a/pkgs/tools/misc/tmux-cssh/default.nix b/pkgs/tools/misc/tmux-cssh/default.nix
deleted file mode 100644
index 7da4293dc0c8..000000000000
--- a/pkgs/tools/misc/tmux-cssh/default.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{ lib, stdenv, fetchFromGitHub, makeWrapper, tmux }:
-
-stdenv.mkDerivation {
-  pname = "tmux-cssh";
-  version = "unstable-2015-10-15";
-
-  src = fetchFromGitHub {
-    owner = "dennishafemann";
-    repo = "tmux-cssh";
-    rev = "21750733c5b6fa2fe23b9e50ce69d8564f2f742a";
-    sha256 = "473e27f3b69864b905d1340d97917cd202705c761611eb3aec4c24521f69b52c";
-  };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  installPhase = ''
-    mkdir -p $out/bin
-    cp tmux-cssh $out/bin/tmux-cssh
-    wrapProgram $out/bin/tmux-cssh --suffix PATH : ${tmux}/bin
-  '';
-
-  meta = {
-    homepage = "https://github.com/dennishafemann/tmux-cssh";
-    description = "SSH to multiple hosts at the same time using tmux";
-
-    longDescription =
-      ''
-      tmux is a terminal multiplexer, like e.g. screen, which gives you a
-      possibility to use multiple virtual terminal session within one real
-      terminal session. tmux-cssh (tmux-cluster-ssh) sets a comfortable and
-      easy to use functionality, clustering and synchronizing virtual
-      tmux-sessions, on top of tmux. No need for a x-server or x-forwarding.
-      tmux-cssh works just with tmux and in an low-level terminal-environment,
-      like most server do.
-      '';
-
-    license = lib.licenses.asl20;
-
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ zimbatm ];
-    mainProgram = "tmux-cssh";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc868ba3f413..742e1e94c996 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13378,8 +13378,6 @@ with pkgs;
 
   tmux = callPackage ../tools/misc/tmux { };
 
-  tmux-cssh = callPackage ../tools/misc/tmux-cssh { };
-
   tmuxp = callPackage ../tools/misc/tmuxp { };
 
   tmuxinator = callPackage ../tools/misc/tmuxinator { };
