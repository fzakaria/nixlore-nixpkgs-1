From: "Atish Nazir" <oss@cognitive-i.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jetbrains: fix JDK configuration for remote development
Date: Thu, 21 Mar 2024 11:49:39 +0000
Message-ID: <297695.patch.e086699de404@nixpkgs.nixlore.dev>
In-Reply-To: <297695@nixpkgs.nixlore.dev>
References: <297695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297695/commits/e086699de404ba3fb798451ab31e05607ee0f247
X-GitHub-Login: atishnazir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Jetbrains IDEs download the remote client GUI on each invocation.
This client is not patched for Nix and includes its own JDK.  JDK
selection can be overriden through environment variable (to a Nix
patched version).

Previously this was done with `JETBRAINSCLIENT_JDK`, now it should
be done with `JETBRAINS_CLIENT_JDK`.

See previous PR #195132.
---
 pkgs/applications/editors/jetbrains/bin/linux.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/jetbrains/bin/linux.nix b/pkgs/applications/editors/jetbrains/bin/linux.nix
index ca70c4e4cec5..f59d6d23bdb1 100644
--- a/pkgs/applications/editors/jetbrains/bin/linux.nix
+++ b/pkgs/applications/editors/jetbrains/bin/linux.nix
@@ -102,6 +102,9 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
     jdk=${jdk.home}
     item=${desktopItem}
 
+    # Jetbrains Remote Client is downloaded at invocation time and is unaware of Nix environment.
+    # Most downloads (after 2024.03.20) use JETBRAINS_CLIENT_JDK instead of JETBRAINSCLIENT_JDK,
+    # export both variants to be on safe side.
     wrapProgram  "$out/$pname/bin/${loName}.sh" \
       --prefix PATH : "${lib.makeBinPath [ jdk coreutils gnugrep which git ]}" \
       --suffix PATH : "${lib.makeBinPath [ python3 ]}" \
@@ -111,6 +114,7 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
       --set-default ANDROID_JAVA_HOME "$jdk" \
       --set-default JAVA_HOME "$jdk" \
       --set-default JETBRAINSCLIENT_JDK "$jdk" \
+      --set-default JETBRAINS_CLIENT_JDK "$jdk" \
       --set-default ${hiName}_JDK "$jdk" \
       --set-default ${hiName}_VM_OPTIONS ${vmoptsFile}
 
