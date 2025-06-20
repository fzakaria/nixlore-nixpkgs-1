From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bc-openldap: init at linphone-5.1.2
Date: Fri, 20 Jun 2025 15:59:25 +0000
Message-ID: <418469.patch.3eb90bd7b397@nixpkgs.nixlore.dev>
In-Reply-To: <418469@nixpkgs.nixlore.dev>
References: <418469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418469/commits/3eb90bd7b397903599a8906d6af18331d9116416
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../0001-fix-tests-compile-error.patch        |  14 ++
 ...remove-client-executables-from-build.patch |  14 ++
 pkgs/by-name/bc/bc-openldap/package.nix       | 154 ++++++++++++++++++
 3 files changed, 182 insertions(+)
 create mode 100644 pkgs/by-name/bc/bc-openldap/0001-fix-tests-compile-error.patch
 create mode 100644 pkgs/by-name/bc/bc-openldap/0002-remove-client-executables-from-build.patch
 create mode 100644 pkgs/by-name/bc/bc-openldap/package.nix

diff --git a/pkgs/by-name/bc/bc-openldap/0001-fix-tests-compile-error.patch b/pkgs/by-name/bc/bc-openldap/0001-fix-tests-compile-error.patch
new file mode 100644
index 000000000000..18b0479e4644
--- /dev/null
+++ b/pkgs/by-name/bc/bc-openldap/0001-fix-tests-compile-error.patch
@@ -0,0 +1,14 @@
+diff --git a/configure b/configure
+index 40d5b2be9..51c7175e6 100755
+--- a/configure
++++ b/configure
+@@ -20730,7 +20730,8 @@ else
+ int
+ main ()
+ {
+-pthread_detach(NULL);
++  pthread_t thread;
++  pthread_detach(thread);
+   ;
+   return 0;
+ }
diff --git a/pkgs/by-name/bc/bc-openldap/0002-remove-client-executables-from-build.patch b/pkgs/by-name/bc/bc-openldap/0002-remove-client-executables-from-build.patch
new file mode 100644
index 000000000000..e57d8574fdb3
--- /dev/null
+++ b/pkgs/by-name/bc/bc-openldap/0002-remove-client-executables-from-build.patch
@@ -0,0 +1,14 @@
+diff --git a/clients/tools/Makefile.in b/clients/tools/Makefile.in
+index 1fecb6156..9956da4af 100644
+--- a/clients/tools/Makefile.in
++++ b/clients/tools/Makefile.in
+@@ -31,9 +31,6 @@ XXLIBS	= $(SECURITY_LIBS) $(LUTIL_LIBS) $(CLIENT_LIBS)
+ XSRCS	= ldsversion.c ldmversion.c lddversion.c ldrversion.c ldpversion.c \
+ 	ldwversion.c ldvversion.c ldcversion.c ldeversion.c lduversion.c
+ 
+-PROGRAMS = ldapsearch ldapmodify ldapdelete ldapmodrdn \
+-	ldappasswd ldapwhoami ldapvc ldapcompare ldapexop ldapurl
+-
+ 
+ ldapsearch:	ldsversion.o
+ 	$(LTLINK) -o $@ ldapsearch.o common.o ldsversion.o $(LIBS)
diff --git a/pkgs/by-name/bc/bc-openldap/package.nix b/pkgs/by-name/bc/bc-openldap/package.nix
new file mode 100644
index 000000000000..9ca1382dde20
--- /dev/null
+++ b/pkgs/by-name/bc/bc-openldap/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  # dependencies
+  cyrus_sasl,
+  groff,
+  libsodium,
+  libtool,
+  openssl,
+  systemdMinimal,
+  libxcrypt,
+
+  # options
+  withModules ? !stdenv.hostPlatform.isStatic,
+
+  fetchFromGitLab,
+}:
+
+stdenv.mkDerivation {
+  pname = "bc-openldap";
+  version = "linphone-5.1.2";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.linphone.org";
+    group = "BC";
+    owner = "public/external";
+    repo = "openldap";
+    rev = "2bca580b6b2ef22c44fbeaeabac6cbdc7c4756e7";
+    hash = "sha256-KEKL8LdcBTnEs7R/8OrA3NEEt9BlM4r1vqDCxp89ulo=";
+  };
+
+  patches = [
+    (fetchurl {
+      name = "test069-sleep.patch";
+      url = "https://bugs.openldap.org/attachment.cgi?id=1051";
+      hash = "sha256-9LcFTswMQojrwHD+PRvlnSrwrISCFcboHypBwoDIZc0=";
+    })
+    ./0001-fix-tests-compile-error.patch
+    ./0002-remove-client-executables-from-build.patch
+  ];
+
+  # TODO: separate "out" and "bin"
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [
+    groff
+  ];
+
+  buildInputs =
+    [
+      (cyrus_sasl.override {
+        inherit openssl;
+      })
+      libtool
+      openssl
+    ]
+    ++ lib.optionals (stdenv.hostPlatform.isLinux) [
+      libxcrypt # causes linking issues on *-darwin
+    ]
+    ++ lib.optionals withModules [
+      libsodium
+    ];
+
+  configureFlags =
+    [
+      "--enable-crypt"
+      "--enable-overlays"
+      "--enable-slapd=no"
+      (lib.enableFeature withModules "argon2")
+      (lib.enableFeature withModules "modules")
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "--with-yielding_select=yes"
+      "ac_cv_func_memcmp_working=yes"
+    ];
+
+  env.CFLAGS = toString ([
+    "-Wno-implicit-int"
+  ]);
+
+  makeFlags = [
+    "CC=${stdenv.cc.targetPrefix}cc"
+    "STRIP=" # Disable install stripping as it breaks cross-compiling. We strip binaries anyway in fixupPhase.
+    "STRIP_OPTS="
+    "sysconfdir=/etc"
+    "systemdsystemunitdir=${placeholder "out"}/lib/systemd/system"
+    "prefix=${placeholder "out"}"
+    # contrib modules require these
+    "moduledir=${placeholder "out"}/lib/modules"
+    "mandir=${placeholder "out"}/share/man"
+  ];
+
+  extraContribModules = [
+    # https://git.openldap.org/openldap/openldap/-/tree/master/contrib/slapd-modules
+    "passwd/sha2"
+    "passwd/pbkdf2"
+    "passwd/totp"
+  ];
+
+  postBuild = ''
+    for module in $extraContribModules; do
+      make $makeFlags CC=$CC -C contrib/slapd-modules/$module
+    done
+  '';
+
+  preCheck = ''
+    substituteInPlace tests/scripts/all \
+      --replace "/bin/rm" "rm"
+
+    # skip flaky tests
+    # https://bugs.openldap.org/show_bug.cgi?id=8623
+    rm -f tests/scripts/test022-ppolicy
+
+    rm -f tests/scripts/test063-delta-multiprovider
+
+    # https://bugs.openldap.org/show_bug.cgi?id=10009
+    # can probably be re-added once https://github.com/cyrusimap/cyrus-sasl/pull/772
+    # has made it to a release
+    rm -f tests/scripts/test076-authid-rewrite
+  '';
+
+  doCheck = true;
+
+  installFlags = [
+    "prefix=${placeholder "out"}"
+    "sysconfdir=${placeholder "out"}/etc"
+    "moduledir=${placeholder "out"}/lib/modules"
+    "INSTALL=install"
+  ];
+
+  postInstall = lib.optionalString withModules ''
+    for module in $extraContribModules; do
+      make $installFlags install -C contrib/slapd-modules/$module
+    done
+    rm -r "$out/bin"
+  '';
+
+  meta = {
+    homepage = "https://gitlab.linphone.org/BC/public/external/openldap";
+    description = "Fork of OpenLDAP by Belledonne Communications";
+    license = lib.licenses.openldap;
+    maintainers = with lib.maintainers; [
+      felixsinger
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
