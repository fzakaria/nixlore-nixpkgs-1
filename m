From: "Adrian Pistol" <vifino@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] chrony: move to by-name
Date: Sun, 06 Oct 2024 11:11:45 +0000
Message-ID: <346858.patch.d2255aecf27c@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858/commits/d2255aecf27c92381550f049db778ad25087294d
X-GitHub-Login: vifino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                   |  2 +-
 pkgs/by-name/ch/chrony/makefile.patch       | 23 ++++++++
 pkgs/by-name/ch/chrony/package.nix          | 64 +++++++++++++++++++++
 pkgs/tools/networking/chrony/default.nix    | 64 ---------------------
 pkgs/tools/networking/chrony/makefile.patch | 23 --------
 pkgs/top-level/all-packages.nix             |  2 -
 6 files changed, 88 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ch/chrony/makefile.patch
 create mode 100644 pkgs/by-name/ch/chrony/package.nix
 delete mode 100644 pkgs/tools/networking/chrony/default.nix
 delete mode 100644 pkgs/tools/networking/chrony/makefile.patch

diff --git a/ci/OWNERS b/ci/OWNERS
index 7c775d469baa..a51ed3ce62db 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -228,7 +228,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/tools/misc/esphome @mweinelt
 
 # Network Time Daemons
-/pkgs/tools/networking/chrony @thoughtpolice
+/pkgs/by-name/ch/chrony @thoughtpolice
 /pkgs/tools/networking/ntp @thoughtpolice
 /pkgs/tools/networking/openntpd @thoughtpolice
 /nixos/modules/services/networking/ntp @thoughtpolice
diff --git a/pkgs/by-name/ch/chrony/makefile.patch b/pkgs/by-name/ch/chrony/makefile.patch
new file mode 100644
index 000000000000..be15ccb5cb22
--- /dev/null
+++ b/pkgs/by-name/ch/chrony/makefile.patch
@@ -0,0 +1,23 @@
+diff --git a/Makefile.in b/Makefile.in
+index ef100a4..47f54f4 100644
+--- a/Makefile.in
++++ b/Makefile.in
+@@ -23,7 +23,7 @@
+ 
+ SYSCONFDIR = @SYSCONFDIR@
+ BINDIR = @BINDIR@
+-SBINDIR = @SBINDIR@
++SBINDIR = @BINDIR@
+ LOCALSTATEDIR = @LOCALSTATEDIR@
+ CHRONYVARDIR = @CHRONYVARDIR@
+ DESTDIR =
+@@ -86,9 +86,7 @@ getdate :
+ 
+ install: chronyd chronyc
+ 	[ -d $(DESTDIR)$(SYSCONFDIR) ] || mkdir -p $(DESTDIR)$(SYSCONFDIR)
+-	[ -d $(DESTDIR)$(SBINDIR) ] || mkdir -p $(DESTDIR)$(SBINDIR)
+ 	[ -d $(DESTDIR)$(BINDIR) ] || mkdir -p $(DESTDIR)$(BINDIR)
+-	[ -d $(DESTDIR)$(CHRONYVARDIR) ] || mkdir -p $(DESTDIR)$(CHRONYVARDIR)
+ 	if [ -f $(DESTDIR)$(SBINDIR)/chronyd ]; then rm -f $(DESTDIR)$(SBINDIR)/chronyd ; fi
+ 	if [ -f $(DESTDIR)$(BINDIR)/chronyc ]; then rm -f $(DESTDIR)$(BINDIR)/chronyc ; fi
+ 	cp chronyd $(DESTDIR)$(SBINDIR)/chronyd
diff --git a/pkgs/by-name/ch/chrony/package.nix b/pkgs/by-name/ch/chrony/package.nix
new file mode 100644
index 000000000000..b18cc5642285
--- /dev/null
+++ b/pkgs/by-name/ch/chrony/package.nix
@@ -0,0 +1,64 @@
+{ lib, stdenv, fetchurl, pkg-config
+, gnutls, libedit, nspr, nss, readline, texinfo
+, libcap, libseccomp, pps-tools
+, nixosTests
+}:
+
+stdenv.mkDerivation rec {
+  pname = "chrony";
+  version = "4.5";
+
+  src = fetchurl {
+    url = "https://download.tuxfamily.org/chrony/${pname}-${version}.tar.gz";
+    hash = "sha256-Gf4dn0Zk1EWmmpbHHo/bYLzY3yTHPROG4CKH9zZq1CI=";
+  };
+
+  outputs = [ "out" "man" ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ gnutls libedit nspr nss readline texinfo ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap libseccomp pps-tools ];
+
+  configureFlags = [
+    "--enable-ntp-signd"
+    "--sbindir=$(out)/bin"
+    "--chronyrundir=/run/chrony"
+  ] ++ lib.optional stdenv.hostPlatform.isLinux "--enable-scfilter";
+
+  patches = [
+    # Cleanup the installation script
+    ./makefile.patch
+  ];
+
+  postPatch = ''
+    patchShebangs test
+  '';
+
+  hardeningEnable = [ "pie" ];
+
+  passthru.tests = { inherit (nixosTests) chrony chrony-ptp; };
+
+  meta = with lib; {
+    description = "Sets your computer's clock from time servers on the Net";
+    homepage = "https://chrony.tuxfamily.org/";
+    license = licenses.gpl2Only;
+    platforms = with platforms; linux ++ freebsd ++ openbsd;
+    maintainers = with maintainers; [ fpletz thoughtpolice ];
+
+    longDescription = ''
+      Chronyd is a daemon which runs in background on the system. It obtains
+      measurements via the network of the system clock’s offset relative to
+      time servers on other systems and adjusts the system time accordingly.
+      For isolated systems, the user can periodically enter the correct time by
+      hand (using Chronyc). In either case, Chronyd determines the rate at
+      which the computer gains or loses time, and compensates for this. Chronyd
+      implements the NTP protocol and can act as either a client or a server.
+
+      Chronyc provides a user interface to Chronyd for monitoring its
+      performance and configuring various settings. It can do so while running
+      on the same computer as the Chronyd instance it is controlling or a
+      different computer.
+    '';
+  };
+}
diff --git a/pkgs/tools/networking/chrony/default.nix b/pkgs/tools/networking/chrony/default.nix
deleted file mode 100644
index b18cc5642285..000000000000
--- a/pkgs/tools/networking/chrony/default.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{ lib, stdenv, fetchurl, pkg-config
-, gnutls, libedit, nspr, nss, readline, texinfo
-, libcap, libseccomp, pps-tools
-, nixosTests
-}:
-
-stdenv.mkDerivation rec {
-  pname = "chrony";
-  version = "4.5";
-
-  src = fetchurl {
-    url = "https://download.tuxfamily.org/chrony/${pname}-${version}.tar.gz";
-    hash = "sha256-Gf4dn0Zk1EWmmpbHHo/bYLzY3yTHPROG4CKH9zZq1CI=";
-  };
-
-  outputs = [ "out" "man" ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [ gnutls libedit nspr nss readline texinfo ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [ libcap libseccomp pps-tools ];
-
-  configureFlags = [
-    "--enable-ntp-signd"
-    "--sbindir=$(out)/bin"
-    "--chronyrundir=/run/chrony"
-  ] ++ lib.optional stdenv.hostPlatform.isLinux "--enable-scfilter";
-
-  patches = [
-    # Cleanup the installation script
-    ./makefile.patch
-  ];
-
-  postPatch = ''
-    patchShebangs test
-  '';
-
-  hardeningEnable = [ "pie" ];
-
-  passthru.tests = { inherit (nixosTests) chrony chrony-ptp; };
-
-  meta = with lib; {
-    description = "Sets your computer's clock from time servers on the Net";
-    homepage = "https://chrony.tuxfamily.org/";
-    license = licenses.gpl2Only;
-    platforms = with platforms; linux ++ freebsd ++ openbsd;
-    maintainers = with maintainers; [ fpletz thoughtpolice ];
-
-    longDescription = ''
-      Chronyd is a daemon which runs in background on the system. It obtains
-      measurements via the network of the system clock’s offset relative to
-      time servers on other systems and adjusts the system time accordingly.
-      For isolated systems, the user can periodically enter the correct time by
-      hand (using Chronyc). In either case, Chronyd determines the rate at
-      which the computer gains or loses time, and compensates for this. Chronyd
-      implements the NTP protocol and can act as either a client or a server.
-
-      Chronyc provides a user interface to Chronyd for monitoring its
-      performance and configuring various settings. It can do so while running
-      on the same computer as the Chronyd instance it is controlling or a
-      different computer.
-    '';
-  };
-}
diff --git a/pkgs/tools/networking/chrony/makefile.patch b/pkgs/tools/networking/chrony/makefile.patch
deleted file mode 100644
index be15ccb5cb22..000000000000
--- a/pkgs/tools/networking/chrony/makefile.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/Makefile.in b/Makefile.in
-index ef100a4..47f54f4 100644
---- a/Makefile.in
-+++ b/Makefile.in
-@@ -23,7 +23,7 @@
- 
- SYSCONFDIR = @SYSCONFDIR@
- BINDIR = @BINDIR@
--SBINDIR = @SBINDIR@
-+SBINDIR = @BINDIR@
- LOCALSTATEDIR = @LOCALSTATEDIR@
- CHRONYVARDIR = @CHRONYVARDIR@
- DESTDIR =
-@@ -86,9 +86,7 @@ getdate :
- 
- install: chronyd chronyc
- 	[ -d $(DESTDIR)$(SYSCONFDIR) ] || mkdir -p $(DESTDIR)$(SYSCONFDIR)
--	[ -d $(DESTDIR)$(SBINDIR) ] || mkdir -p $(DESTDIR)$(SBINDIR)
- 	[ -d $(DESTDIR)$(BINDIR) ] || mkdir -p $(DESTDIR)$(BINDIR)
--	[ -d $(DESTDIR)$(CHRONYVARDIR) ] || mkdir -p $(DESTDIR)$(CHRONYVARDIR)
- 	if [ -f $(DESTDIR)$(SBINDIR)/chronyd ]; then rm -f $(DESTDIR)$(SBINDIR)/chronyd ; fi
- 	if [ -f $(DESTDIR)$(BINDIR)/chronyc ]; then rm -f $(DESTDIR)$(BINDIR)/chronyc ; fi
- 	cp chronyd $(DESTDIR)$(SBINDIR)/chronyd
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c58aaa8b0f2..f645c420fdee 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6269,8 +6269,6 @@ with pkgs;
 
   chkrootkit = callPackage ../tools/security/chkrootkit { };
 
-  chrony = callPackage ../tools/networking/chrony { };
-
   chunkfs = callPackage ../tools/filesystems/chunkfs { };
 
   chunksync = callPackage ../tools/backup/chunksync { };
