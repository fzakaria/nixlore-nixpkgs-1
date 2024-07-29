From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bsd-finger: adopt and refactor
Date: Mon, 29 Jul 2024 15:02:36 +0000
Message-ID: <330877.patch.70a9ac30edc1@nixpkgs.nixlore.dev>
In-Reply-To: <330877@nixpkgs.nixlore.dev>
References: <330877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330877/commits/70a9ac30edc1ec8f855675955ca3d6af26b9ffb9
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- migrate to by-name
- convert to finalAttrs design pattern
- get rid of fetchDebianPatch
- set mainProgram according to buildProduct
- deprecate buildClient
- nixfmt-rfc-style
- adopted by AndersonTorres
---
 pkgs/by-name/bs/bsd-finger/package.nix       | 209 +++++++++++++++++++
 pkgs/tools/networking/bsd-finger/default.nix | 177 ----------------
 pkgs/top-level/all-packages.nix              |   5 +-
 3 files changed, 212 insertions(+), 179 deletions(-)
 create mode 100644 pkgs/by-name/bs/bsd-finger/package.nix
 delete mode 100644 pkgs/tools/networking/bsd-finger/default.nix

diff --git a/pkgs/by-name/bs/bsd-finger/package.nix b/pkgs/by-name/bs/bsd-finger/package.nix
new file mode 100644
index 000000000000..1e55dc65d928
--- /dev/null
+++ b/pkgs/by-name/bs/bsd-finger/package.nix
@@ -0,0 +1,209 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  # Configurable options
+  buildProduct ? # can be "client" or "daemon"
+    if buildClient != null then
+      lib.warn ''
+        buildClient is deprecated;
+        use buildProduct instead
+      '' (if buildClient then "client" else "daemon")
+    else
+      "client",
+  # Deprecated options
+  # Remove them before next version of either Nixpkgs or bsd-finger itself
+  buildClient ? null,
+}:
+
+assert lib.elem buildProduct [
+  "client"
+  "daemon"
+];
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bsd-finger" + lib.optionalString (buildProduct == "daemon") "d";
+  version = "0.17";
+
+  src = fetchurl {
+    url = "http://ftp.de.debian.org/debian/pool/main/b/bsd-finger/bsd-finger_${finalAttrs.version}.orig.tar.bz2";
+    hash = "sha256-KLNNYF0j6mh9eeD8SMA1q+gPiNnBVH56pGeW0QgcA2M=";
+  };
+
+  patches =
+    let
+      debianRevision = "17";
+      generateUrl =
+        patchName:
+        "https://sources.debian.org/data/main/b/bsd-finger/${finalAttrs.version}-${debianRevision}/debian/patches/${patchName}.patch";
+    in
+    [
+      # Patches original finger sources to make the programs more robust and
+      # compatible
+      (fetchpatch {
+        url = generateUrl "01-legacy";
+        hash = "sha256-84znJLXez4w6WB2nOW+PHK/0srE0iG9nGAjO1/AGczw=";
+      })
+
+      # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=518559
+      #
+      # Doesn't work with a non-iterable nsswitch source
+      #
+      # Currently, "finger tabbott" works by iterating through the list of users
+      # on the system using getpwent and checking if any of them match
+      # "tabbott".
+      #
+      # Some nsswitch backends (including Hesiod and LDAP[1]) do not support
+      # iterating through the complete list of users.  These nsswitch backends
+      # instead only fully support looking up a user's information by username
+      # or uid.
+      #
+      # So, if tabbott is a user whose nsswitch information comes from LDAP,
+      # then "finger tabbott" will incorrectly report "finger: tabbott: no such
+      # user."  "finger -m tabbott" does work correctly, however, because it
+      # looks up the matching username using getpwnam.
+      #
+      # A fix for this is to always look up an argument to finger for a username
+      # match, and having -m only control whether finger searches the entire
+      # user database for real name matches.  Patch attached.
+      #
+      # This patch has the advantageous side effect that if there are some real
+      # name matches and a username match, finger will always display the
+      # username match first (rather than in some random place in the list).
+      #
+      #     -Tim Abbott
+      #
+      # [1] with LDAP, it is typically the case that one can iterate through
+      # only the first 100 results from a query.
+      (fetchpatch {
+        url = generateUrl "02-518559-nsswitch-sources";
+        hash = "sha256-oBXJ/kr/czevWk0TcsutGINNwCoHnEStRT8Jfgp/lbM=";
+      })
+
+      # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=468454
+      # Implement IPv6 capacity for the server Fingerd.
+      (fetchpatch {
+        url = generateUrl "03-468454-fingerd-ipv6";
+        hash = "sha256-a5+qoy2UKa2nCJrwrfJ5VPZoACFXFQ1j/rweoMYW1Z0=";
+      })
+
+      # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=468454
+      # Implement IPv6 capability for the client Finger.
+      (fetchpatch {
+        url = generateUrl "04-468454-finger-ipv6";
+        hash = "sha256-cg93NL02lJm/5Freegb3EbjDAQVkurLEEJifcyQRRfk=";
+      })
+
+      # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=547014
+      # From: "Matthew A. Dunford" <mdunford@lbl.gov>
+      #
+      # finger segfaults when it comes across a netgroup entry in /etc/passwd.
+      # A netgroup entry doesn't include many of the fields in a normal passwd
+      # entry, so pw->pw_gecos is set to NULL, which causes finger to core dump.
+      #
+      # Here is part of a /etc/passwd file with a netgroup entry:
+      #
+      # nobody:x:65534:65534:nobody:/nonexistent:/bin/sh +@operator
+      #
+      # This patch sidesteps what finger considers a malformed passwd entry:
+      (fetchpatch {
+        url = generateUrl "05-547014-netgroup";
+        hash = "sha256-d+ufp7nPZwW+t+EWASzHrXT/O6zSzt6OOV12cKVo3P0=";
+      })
+
+      # Decrease timeout length during connect().
+      # In cases where a name server is answering with A as well as AAAA
+      # records, but the system to be queried has lost a corresponding address,
+      # the TCP handshake timeout will cause a long delay before allowing the
+      # query of the next address family, or the next address in general.
+      #  .
+      # The use of a trivial signal handler for SIGALRM allows the reduction of
+      # this timeout, thus producing better responsiveness for the interactive
+      # user of the Finger service.
+      # Author: Mats Erik Andersson <debian@gisladisker.se>
+      (fetchpatch {
+        url = generateUrl "06-572211-decrease-timeout";
+        hash = "sha256-KtNGU5mmX1nnxQc7XnYoUuVW4We2cF81+x6EQrHF7g0=";
+      })
+
+      # Use cmake as build system
+      (fetchpatch {
+        url = generateUrl "use-cmake-as-buildsystem";
+        hash = "sha256-YOmkF6Oxowy15mCE1pCvHKnLEXglijWFG6eydnZJFhM=";
+      })
+
+      # Debian-specific changes to the cmake build system (that NixOS will also
+      # benefit from)
+      # Adds -D_GNU_SOURCE, which will enable many C extensions that finger
+      # benefits from
+      (fetchpatch {
+        url = generateUrl "use-cmake-as-buildsystem-debian-extras";
+        hash = "sha256-T3DWpyyz15JCiVJ41RrJEhsmicei8G3OaKpxvzOCcBU=";
+      })
+
+      # Fix typo at fingerd man page (Josue Ortega <josue@debian.org>)
+      (fetchpatch {
+        url = generateUrl "fix-fingerd-man-typo";
+        hash = "sha256-f59osGi0a8Tkm2Vxg2+H2brH8WproCDvbPf4jXwi6ag=";
+      })
+    ];
+
+  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
+
+  preBuild =
+    let
+      subdir =
+        {
+          "client" = "finger";
+          "daemon" = "fingerd";
+        }
+        .${buildProduct};
+    in
+    ''
+      cd ${subdir}
+    '';
+
+  preInstall =
+    let
+      bindir =
+        {
+          "client" = "bin";
+          "daemon" = "sbin";
+        }
+        .${buildProduct};
+
+      mandir =
+        {
+          "client" = "man1";
+          "daemon" = "man8";
+        }
+        .${buildProduct};
+    in
+    ''
+      mkdir -p $out/${bindir} $out/man/${mandir}
+    '';
+
+  postInstall = lib.optionalString (buildProduct == "daemon") ''
+    pushd $out/sbin
+    ln -s in.fingerd fingerd
+    popd
+  '';
+
+  meta = {
+    description =
+      {
+        "client" = "User information lookup program";
+        "daemon" = "Remote user information server";
+      }
+      .${buildProduct};
+    license = lib.licenses.bsdOriginal;
+    mainProgram =
+      {
+        "client" = "finger";
+        "daemon" = "fingerd";
+      }
+      .${buildProduct};
+    maintainers = with lib.maintainers; [ AndersonTorres ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/tools/networking/bsd-finger/default.nix b/pkgs/tools/networking/bsd-finger/default.nix
deleted file mode 100644
index b8eda1bc216f..000000000000
--- a/pkgs/tools/networking/bsd-finger/default.nix
+++ /dev/null
@@ -1,177 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchDebianPatch,
-  buildClient ? true,
-}:
-
-stdenv.mkDerivation rec {
-  srcName = "bsd-finger";
-  pname = srcName + lib.optionalString (!buildClient) "d";
-  version = "0.17";
-
-  src = fetchurl {
-    url = "http://ftp.de.debian.org/debian/pool/main/b/bsd-finger/bsd-finger_${version}.orig.tar.bz2";
-    hash = "sha256-KLNNYF0j6mh9eeD8SMA1q+gPiNnBVH56pGeW0QgcA2M=";
-  };
-
-  debianRevision = "17";
-
-  # outputs = [ "out" "man" ];
-
-  env.NIX_CFLAGS_COMPILE = "-D_GNU_SOURCE";
-
-  patches = [
-    # Patches original finger sources to make the programs more robust and compatible
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "01-legacy.patch";
-      hash = "sha256-84znJLXez4w6WB2nOW+PHK/0srE0iG9nGAjO1/AGczw=";
-    })
-
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=518559
-    #
-    # Doesn't work with a non-iterable nsswitch source
-    #
-    # Currently, "finger tabbott" works by iterating through the list of users
-    # on the system using getpwent and checking if any of them match "tabbott".
-    #
-    # Some nsswitch backends (including Hesiod and LDAP[1]) do not support
-    # iterating through the complete list of users.  These nsswitch backends
-    # instead only fully support looking up a user's information by username or
-    # uid.
-    #
-    # So, if tabbott is a user whose nsswitch information comes from LDAP, then
-    # "finger tabbott" will incorrectly report "finger: tabbott: no such user."
-    # "finger -m tabbott" does work correctly, however, because it looks up the
-    # matching username using getpwnam.
-    #
-    # A fix for this is to always look up an argument to finger for a username
-    # match, and having -m only control whether finger searches the entire user
-    # database for real name matches.  Patch attached.
-    #
-    # This patch has the advantageous side effect that if there are some real
-    # name matches and a username match, finger will always display the username
-    # match first (rather than in some random place in the list).
-    #
-    #     -Tim Abbott
-    #
-    # [1] with LDAP, it is typically the case that one can iterate through only
-    # the first 100 results from a query.
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "02-518559-nsswitch-sources.patch";
-      hash = "sha256-oBXJ/kr/czevWk0TcsutGINNwCoHnEStRT8Jfgp/lbM=";
-    })
-
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=468454
-    # Implement IPv6 capacity for the server Fingerd.
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "03-468454-fingerd-ipv6.patch";
-      hash = "sha256-a5+qoy2UKa2nCJrwrfJ5VPZoACFXFQ1j/rweoMYW1Z0=";
-    })
-
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=468454
-    # Implement IPv6 capability for the client Finger.
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "04-468454-finger-ipv6.patch";
-      hash = "sha256-cg93NL02lJm/5Freegb3EbjDAQVkurLEEJifcyQRRfk=";
-    })
-
-    # http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=547014
-    # From: "Matthew A. Dunford" <mdunford@lbl.gov>
-    #
-    # finger segfaults when it comes across a netgroup entry in /etc/passwd.
-    # A netgroup entry doesn't include many of the fields in a normal passwd
-    # entry, so pw->pw_gecos is set to NULL, which causes finger to core
-    # dump.
-    #
-    # Here is part of a /etc/passwd file with a netgroup entry:
-    #
-    # nobody:x:65534:65534:nobody:/nonexistent:/bin/sh
-    # +@operator
-    #
-    # This patch sidesteps what finger considers a malformed passwd entry:
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "05-547014-netgroup.patch";
-      hash = "sha256-d+ufp7nPZwW+t+EWASzHrXT/O6zSzt6OOV12cKVo3P0=";
-    })
-
-    # Decrease timeout length during connect().
-    # In cases where a name server is answering with A as well as AAAA records,
-    # but the system to be queried has lost a corresponding address, the TCP
-    # handshake timeout will cause a long delay before allowing the query of
-    # the next address family, or the next address in general.
-    #  .
-    # The use of a trivial signal handler for SIGALRM allows the reduction
-    # of this timeout, thus producing better responsiveness for the interactive
-    # user of the Finger service.
-    # Author: Mats Erik Andersson <debian@gisladisker.se>
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "06-572211-decrease-timeout.patch";
-      hash = "sha256-KtNGU5mmX1nnxQc7XnYoUuVW4We2cF81+x6EQrHF7g0=";
-    })
-
-    # Use cmake as build system
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "use-cmake-as-buildsystem.patch";
-      hash = "sha256-YOmkF6Oxowy15mCE1pCvHKnLEXglijWFG6eydnZJFhM=";
-    })
-
-    # Debian-specific changes to the cmake build system (that NixOS will also benefit from)
-    # Adds -D_GNU_SOURCE, which will enable many C extensions that finger benefits from
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "use-cmake-as-buildsystem-debian-extras.patch";
-      hash = "sha256-T3DWpyyz15JCiVJ41RrJEhsmicei8G3OaKpxvzOCcBU=";
-    })
-
-    # Fix typo at fingerd man page (Josue Ortega <josue@debian.org>)
-    (fetchDebianPatch {
-      pname = srcName;
-      inherit version debianRevision;
-      patch = "fix-fingerd-man-typo.patch";
-      hash = "sha256-f59osGi0a8Tkm2Vxg2+H2brH8WproCDvbPf4jXwi6ag=";
-    })
-  ];
-
-  preBuild =
-    let
-      srcdir = if buildClient then "finger" else "fingerd";
-    in
-    ''
-      cd ${srcdir}
-    '';
-
-  preInstall =
-    let
-      bindir = if buildClient then "bin" else "sbin";
-      mandir = if buildClient then "man/man1" else "man/man8";
-    in
-    ''
-      mkdir -p $out/${bindir} $out/${mandir}
-    '';
-
-  meta = with lib; {
-    description =
-      if buildClient then "User information lookup program" else "Remote user information server";
-    platforms = platforms.linux;
-    license = licenses.bsdOriginal;
-    mainProgram = "finger";
-  };
-}
-# TODO: multiple outputs (manpage)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b3bb6922779c..fd5a1c2a1039 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7837,8 +7837,9 @@ with pkgs;
 
   fingerprintx = callPackage ../tools/security/fingerprintx { };
 
-  bsd-finger = callPackage ../tools/networking/bsd-finger { };
-  bsd-fingerd = bsd-finger.override({ buildClient = false; });
+  bsd-fingerd = bsd-finger.override({
+    buildProduct = "daemon";
+  });
 
   iprange = callPackage ../applications/networking/firehol/iprange.nix { };
 
