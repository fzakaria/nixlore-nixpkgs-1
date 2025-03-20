From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] erlang: drop unnecessary autoconf
Date: Thu, 20 Mar 2025 18:32:32 +0000
Message-ID: <391632.patch.07a47f4744aa@nixpkgs.nixlore.dev>
In-Reply-To: <391632@nixpkgs.nixlore.dev>
References: <391632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391632/commits/07a47f4744aa96a30079b066f67aab474e4882db
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/erlang/generic-builder.nix | 6 ------
 pkgs/top-level/beam-packages.nix                         | 4 ----
 2 files changed, 10 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index e86b1f434647..01ab649261e5 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -12,7 +12,6 @@
   openssl,
   perl,
   runtimeShell,
-  autoconf,
   openjdk11 ? null, # javacSupport
   unixODBC ? null, # odbcSupport
   libGL ? null,
@@ -121,7 +120,6 @@ stdenv.mkDerivation (
     LANG = "C.UTF-8";
 
     nativeBuildInputs = [
-      autoconf
       makeWrapper
       perl
       gnum4
@@ -161,10 +159,6 @@ stdenv.mkDerivation (
           --replace-fail '"sh ' '"${runtimeShell} '
       '';
 
-    preConfigure = ''
-      ./otp_build autoconf
-    '';
-
     configureFlags =
       [ "--with-ssl=${lib.getOutput "out" opensslPackage}" ]
       ++ [ "--with-ssl-incl=${lib.getDev opensslPackage}" ] # This flag was introduced in R24
diff --git a/pkgs/top-level/beam-packages.nix b/pkgs/top-level/beam-packages.nix
index 5276382b4f8e..55b9d17aa5e3 100644
--- a/pkgs/top-level/beam-packages.nix
+++ b/pkgs/top-level/beam-packages.nix
@@ -3,7 +3,6 @@
   beam,
   callPackage,
   wxGTK32,
-  buildPackages,
   stdenv,
   wxSupport ? true,
   systemd,
@@ -38,21 +37,18 @@ in
     erlang_27 = self.beamLib.callErlang ../development/interpreters/erlang/27.nix {
       wxGTK = wxGTK32;
       parallelBuild = true;
-      autoconf = buildPackages.autoconf269;
       inherit wxSupport systemdSupport;
     };
 
     erlang_26 = self.beamLib.callErlang ../development/interpreters/erlang/26.nix {
       wxGTK = wxGTK32;
       parallelBuild = true;
-      autoconf = buildPackages.autoconf269;
       inherit wxSupport systemdSupport;
     };
 
     erlang_25 = self.beamLib.callErlang ../development/interpreters/erlang/25.nix {
       wxGTK = wxGTK32;
       parallelBuild = true;
-      autoconf = buildPackages.autoconf269;
       inherit wxSupport systemdSupport;
     };
 
