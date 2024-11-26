From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] perl: Fix build for OpenBSD
Date: Tue, 26 Nov 2024 20:11:32 +0000
Message-ID: <359391.patch.e20eb96847d9@nixpkgs.nixlore.dev>
In-Reply-To: <359391@nixpkgs.nixlore.dev>
References: <359391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359391/commits/e20eb96847d9969a9d0a2d92fb28951f9417e73d
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

perl cross requires some hints to be able to successfully build for
OpenBSD. For some reason adding these hints breaks other cross builds,
so just add them when needed.

Co-Authored-By: Audrey Dutcher <audrey@rhelmot.io>
---
 pkgs/development/interpreters/perl/interpreter.nix    |  9 ++++++++-
 .../development/interpreters/perl/openbsd-hints.patch | 11 +++++++++++
 2 files changed, 19 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/interpreters/perl/openbsd-hints.patch

diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index d23eb7355d6a..3fffb54a2faa 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -62,7 +62,9 @@ stdenv.mkDerivation (rec {
 
   disallowedReferences = [ stdenv.cc ];
 
-  patches = []
+  patches = lib.optionals (crossCompiling && stdenv.hostPlatform.isOpenBSD) [
+    ./openbsd-hints.patch
+  ]
     # Do not look in /usr etc. for dependencies.
     ++ lib.optional ((lib.versions.majorMinor version) == "5.38") ./no-sys-dirs-5.38.0.patch
     ++ lib.optional ((lib.versions.majorMinor version) == "5.40") ./no-sys-dirs-5.40.0.patch
@@ -130,6 +132,11 @@ stdenv.mkDerivation (rec {
     ++ lib.optional stdenv.hostPlatform.isSunOS "-Dcc=gcc"
     ++ lib.optional enableThreading "-Dusethreads"
     ++ lib.optional (!enableCrypt) "-A clear:d_crypt_r"
+    ++ lib.optionals (crossCompiling && stdenv.hostPlatform.isOpenBSD) [
+      # When building for OpenBSD perl fails unless we manually set osname
+      # but manually setting osname on FreeBSD causes it to fail.
+      "-Dosname=${stdenv.hostPlatform.parsed.kernel.name}"
+    ]
     ++ lib.optionals (stdenv.hostPlatform.isFreeBSD && crossCompiling && enableCrypt) [
       # https://github.com/Perl/perl5/issues/22295
       # configure cannot figure out that we have crypt automatically, but we really do
diff --git a/pkgs/development/interpreters/perl/openbsd-hints.patch b/pkgs/development/interpreters/perl/openbsd-hints.patch
new file mode 100644
index 000000000000..db7abbdf13ff
--- /dev/null
+++ b/pkgs/development/interpreters/perl/openbsd-hints.patch
@@ -0,0 +1,11 @@
+diff --git a/cnf/hints/openbsd b/cnf/hints/openbsd
+new file mode 100644
+index 0000000..982cd66
+--- /dev/null
++++ b/cnf/hints/openbsd
+@@ -0,0 +1,5 @@
++# OpenBSD syscalls
++d_nanosleep='define'
++
++# libraries to test
++libswanted='m'
