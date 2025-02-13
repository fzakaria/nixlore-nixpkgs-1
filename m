From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] bird: rename bird to bird2
Date: Thu, 13 Feb 2025 19:03:06 +0000
Message-ID: <381838.patch.784dcefb3e7a@nixpkgs.nixlore.dev>
In-Reply-To: <381838@nixpkgs.nixlore.dev>
References: <381838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381838/commits/784dcefb3e7a12da1851044b7c7be5601a47f562
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is done to enable us to introduce bird3 without causing confusion.

(cherry picked from commit 2338d14f6256b4a082d89d448481bcea922eff43)
---
 .../bi/bird/dont-create-sysconfdir-2.patch    |  6 ---
 pkgs/by-name/bi/bird/package.nix              | 51 -------------------
 .../bi/bird2/dont-create-sysconfdir-2.patch   |  6 +++
 pkgs/by-name/bi/bird2/package.nix             | 51 +++++++++++++++++++
 pkgs/top-level/aliases.nix                    |  2 +-
 5 files changed, 58 insertions(+), 58 deletions(-)
 delete mode 100644 pkgs/by-name/bi/bird/dont-create-sysconfdir-2.patch
 delete mode 100644 pkgs/by-name/bi/bird/package.nix
 create mode 100644 pkgs/by-name/bi/bird2/dont-create-sysconfdir-2.patch
 create mode 100644 pkgs/by-name/bi/bird2/package.nix

diff --git a/pkgs/by-name/bi/bird/dont-create-sysconfdir-2.patch b/pkgs/by-name/bi/bird/dont-create-sysconfdir-2.patch
deleted file mode 100644
index 247164461183..000000000000
--- a/pkgs/by-name/bi/bird/dont-create-sysconfdir-2.patch
+++ /dev/null
@@ -1,6 +0,0 @@
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -165,2 +165,2 @@
- install: all
--	$(INSTALL) -d $(DESTDIR)/$(sbindir) $(DESTDIR)/$(sysconfdir) $(DESTDIR)/$(runstatedir)
-+	$(INSTALL) -d $(DESTDIR)/$(sbindir) $(DESTDIR)/$(sysconfdir)
diff --git a/pkgs/by-name/bi/bird/package.nix b/pkgs/by-name/bi/bird/package.nix
deleted file mode 100644
index 238af5251a96..000000000000
--- a/pkgs/by-name/bi/bird/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  flex,
-  bison,
-  readline,
-  libssh,
-  nixosTests,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bird";
-  version = "2.16.1";
-
-  src = fetchurl {
-    url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
-    hash = "sha256-9uWcvMrKYmaK6gIGhyS9QnuexEnH4PD8VoFQOYjHNbQ=";
-  };
-
-  nativeBuildInputs = [
-    flex
-    bison
-  ];
-  buildInputs = [
-    readline
-    libssh
-  ];
-
-  patches = [
-    ./dont-create-sysconfdir-2.patch
-  ];
-
-  CPP = "${stdenv.cc.targetPrefix}cpp -E";
-
-  configureFlags = [
-    "--localstatedir=/var"
-    "--runstatedir=/run/bird"
-  ];
-
-  passthru.tests = nixosTests.bird;
-
-  meta = with lib; {
-    changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
-    description = "BIRD Internet Routing Daemon";
-    homepage = "http://bird.network.cz";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ herbetom ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/bi/bird2/dont-create-sysconfdir-2.patch b/pkgs/by-name/bi/bird2/dont-create-sysconfdir-2.patch
new file mode 100644
index 000000000000..247164461183
--- /dev/null
+++ b/pkgs/by-name/bi/bird2/dont-create-sysconfdir-2.patch
@@ -0,0 +1,6 @@
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -165,2 +165,2 @@
+ install: all
+-	$(INSTALL) -d $(DESTDIR)/$(sbindir) $(DESTDIR)/$(sysconfdir) $(DESTDIR)/$(runstatedir)
++	$(INSTALL) -d $(DESTDIR)/$(sbindir) $(DESTDIR)/$(sysconfdir)
diff --git a/pkgs/by-name/bi/bird2/package.nix b/pkgs/by-name/bi/bird2/package.nix
new file mode 100644
index 000000000000..238af5251a96
--- /dev/null
+++ b/pkgs/by-name/bi/bird2/package.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  flex,
+  bison,
+  readline,
+  libssh,
+  nixosTests,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "bird";
+  version = "2.16.1";
+
+  src = fetchurl {
+    url = "ftp://bird.network.cz/pub/bird/${pname}-${version}.tar.gz";
+    hash = "sha256-9uWcvMrKYmaK6gIGhyS9QnuexEnH4PD8VoFQOYjHNbQ=";
+  };
+
+  nativeBuildInputs = [
+    flex
+    bison
+  ];
+  buildInputs = [
+    readline
+    libssh
+  ];
+
+  patches = [
+    ./dont-create-sysconfdir-2.patch
+  ];
+
+  CPP = "${stdenv.cc.targetPrefix}cpp -E";
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--runstatedir=/run/bird"
+  ];
+
+  passthru.tests = nixosTests.bird;
+
+  meta = with lib; {
+    changelog = "https://gitlab.nic.cz/labs/bird/-/blob/v${version}/NEWS";
+    description = "BIRD Internet Routing Daemon";
+    homepage = "http://bird.network.cz";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ herbetom ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ec2297bb4843..15c5b6a4be52 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -142,7 +142,7 @@ mapAliases {
   bibata-extra-cursors = throw "bibata-cursors has been removed as it was broken"; # Added 2024-07-15
   bitcoin-unlimited = throw "bitcoin-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
   bitcoind-unlimited = throw "bitcoind-unlimited has been removed as it was broken and unmaintained"; # Added 2024-07-15
-  bird2 = bird; # Added 2022-02-21
+  bird = bird2; # Added 2025-01-11
   bitwarden = bitwarden-desktop; # Added 2024-02-25
   blender-with-packages = args:
     lib.warn "blender-with-packages is deprecated in favor of blender.withPackages, e.g. `blender.withPackages(ps: [ ps.foobar ])`"
