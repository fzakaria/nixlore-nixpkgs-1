From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] dovecot_pigeonhole: add 2.4.2 alongside 0.5.21.1
Date: Sun, 25 May 2025 20:12:34 +0000
Message-ID: <410912.patch.ba1de3a97fab@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/ba1de3a97fab54066c62a46dbac10b0569819816
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/2_3.nix               |  3 +
 pkgs/by-name/do/dovecot/generic.nix           |  4 ++
 pkgs/by-name/do/dovecot/package.nix           |  7 ++-
 pkgs/by-name/do/dovecot_pigeonhole/2_3.nix    | 12 ++++
 .../by-name/do/dovecot_pigeonhole/generic.nix | 55 +++++++++++++++++++
 .../by-name/do/dovecot_pigeonhole/package.nix | 50 ++---------------
 pkgs/top-level/all-packages.nix               |  3 +
 7 files changed, 89 insertions(+), 45 deletions(-)
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/2_3.nix
 create mode 100644 pkgs/by-name/do/dovecot_pigeonhole/generic.nix

diff --git a/pkgs/by-name/do/dovecot/2_3.nix b/pkgs/by-name/do/dovecot/2_3.nix
index 7f191f5df4a1..5988a7b66f14 100644
--- a/pkgs/by-name/do/dovecot/2_3.nix
+++ b/pkgs/by-name/do/dovecot/2_3.nix
@@ -1,6 +1,7 @@
 {
   callPackage,
   fetchpatch,
+  dovecot_pigeonhole_2_3,
 }:
 callPackage ./generic.nix { } {
   version = "2.3.21.1";
@@ -19,4 +20,6 @@ callPackage ./generic.nix { } {
       hash = "sha256-dAX80dRqOba9Fkzl11ChYJ6vqcgfkaw/o+TOQKCnnns=";
     })
   ];
+
+  dovecot_pigeonhole = dovecot_pigeonhole_2_3;
 }
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 9790ae58d6e6..f635109d5008 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -46,6 +46,8 @@
   version,
   hash,
   patches ? [ ],
+  # Re-exported plugins for this version
+  dovecot_pigeonhole,
 }:
 stdenv.mkDerivation {
   pname = "dovecot";
@@ -210,5 +212,7 @@ stdenv.mkDerivation {
       opensmtpd-interaction = nixosTests.opensmtpd;
       inherit (nixosTests) dovecot;
     };
+
+    pigeonhole = dovecot_pigeonhole;
   };
 }
diff --git a/pkgs/by-name/do/dovecot/package.nix b/pkgs/by-name/do/dovecot/package.nix
index 97d4dad4bb00..22706eaba829 100644
--- a/pkgs/by-name/do/dovecot/package.nix
+++ b/pkgs/by-name/do/dovecot/package.nix
@@ -1,4 +1,7 @@
-{ callPackage }:
+{
+  callPackage,
+  dovecot_pigeonhole,
+}:
 callPackage ./generic.nix { } {
   version = "2.4.2";
   hash = "sha256-LNYuTSK5/ByAvThklzmVDw29o0+8PmJiT7aEImTpPG4=";
@@ -6,4 +9,6 @@ callPackage ./generic.nix { } {
     # Fix loading extended modules.
     ./load-extended-modules.patch
   ];
+
+  inherit dovecot_pigeonhole;
 }
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/2_3.nix b/pkgs/by-name/do/dovecot_pigeonhole/2_3.nix
new file mode 100644
index 000000000000..a5693b057aa8
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/2_3.nix
@@ -0,0 +1,12 @@
+{
+  lib,
+  callPackage,
+  dovecot_2_3,
+}:
+callPackage ./generic.nix { } rec {
+  url = "https://pigeonhole.dovecot.org/releases/${lib.versions.majorMinor dovecot.version}/dovecot-${lib.versions.majorMinor dovecot.version}-pigeonhole-${version}.tar.gz";
+  version = "0.5.21.1";
+  hash = "sha256-A3fbKEtiByPeBgQxEV+y53keHfQyFBGvcYIB1pJcRpI=";
+
+  dovecot = dovecot_2_3;
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
new file mode 100644
index 000000000000..f77bf581bcbb
--- /dev/null
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -0,0 +1,55 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openssl,
+  openldap,
+}:
+{
+  url,
+  version,
+  hash,
+  dovecot,
+}:
+stdenv.mkDerivation rec {
+  pname = "dovecot-pigeonhole";
+  inherit version;
+
+  src = fetchurl {
+    inherit url hash;
+  };
+
+  buildInputs = [
+    dovecot
+    openssl
+  ]
+  ++ lib.optionals (lib.versionAtLeast version "2.4") [
+    openldap
+  ];
+
+  preConfigure = ''
+    substituteInPlace src/managesieve/managesieve-settings.c --replace-fail \
+      ".executable = \"managesieve\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve\""
+    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace-fail \
+      ".executable = \"managesieve-login\"" \
+      ".executable = \"$out/libexec/dovecot/managesieve-login\""
+  '';
+
+  configureFlags = [
+    "--with-dovecot=${dovecot}/lib/dovecot"
+    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
+    "--without-dovecot-install-dirs"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = with lib; {
+    homepage = "https://pigeonhole.dovecot.org/";
+    description = "Sieve plugin for the Dovecot IMAP server";
+    license = licenses.lgpl21Only;
+    maintainers = with maintainers; [ globin ];
+    teams = [ teams.helsinki-systems ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/do/dovecot_pigeonhole/package.nix b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
index d28c342e8614..8e2c6236a36d 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/package.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/package.nix
@@ -1,50 +1,12 @@
 {
   lib,
-  stdenv,
-  fetchurl,
+  callPackage,
   dovecot,
-  openssl,
 }:
-let
-  dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
-in
-stdenv.mkDerivation rec {
-  pname = "dovecot-pigeonhole";
-  version = "0.5.21.1";
+callPackage ./generic.nix { } rec {
+  url = "https://pigeonhole.dovecot.org/releases/${lib.versions.majorMinor dovecot.version}/dovecot-pigeonhole-${version}.tar.gz";
+  version = "2.4.2";
+  hash = "sha256-wvkM8qAVT5SELODYyvyB8oLQ+Y38O1HDt8I4XFMxb5c=";
 
-  src = fetchurl {
-    url = "https://pigeonhole.dovecot.org/releases/${dovecotMajorMinor}/dovecot-${dovecotMajorMinor}-pigeonhole-${version}.tar.gz";
-    hash = "sha256-A3fbKEtiByPeBgQxEV+y53keHfQyFBGvcYIB1pJcRpI=";
-  };
-
-  buildInputs = [
-    dovecot
-    openssl
-  ];
-
-  preConfigure = ''
-    substituteInPlace src/managesieve/managesieve-settings.c --replace \
-      ".executable = \"managesieve\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve\""
-    substituteInPlace src/managesieve-login/managesieve-login-settings.c --replace \
-      ".executable = \"managesieve-login\"" \
-      ".executable = \"$out/libexec/dovecot/managesieve-login\""
-  '';
-
-  configureFlags = [
-    "--with-dovecot=${dovecot}/lib/dovecot"
-    "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
-    "--without-dovecot-install-dirs"
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://pigeonhole.dovecot.org/";
-    description = "Sieve plugin for the Dovecot IMAP server";
-    license = lib.licenses.lgpl21Only;
-    maintainers = [ ];
-    teams = [ lib.teams.helsinki-systems ];
-    platforms = lib.platforms.unix;
-  };
+  inherit dovecot;
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a6b8414b92ea..7a907a19e30a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8979,6 +8979,9 @@ with pkgs;
   dovecot_2_3 = callPackage ../by-name/do/dovecot/2_3.nix { };
   dovecot_2_4 = callPackage ../by-name/do/dovecot/package.nix { };
 
+  dovecot_pigeonhole_2_3 = callPackage ../by-name/do/dovecot_pigeonhole/2_3.nix { };
+  dovecot_pigeonhole_2_4 = callPackage ../by-name/do/dovecot_pigeonhole/package.nix { };
+
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
