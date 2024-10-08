From: "KSJ2000" <katsho123@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/67] git: nixfmt & alphabetize
Date: Tue, 08 Oct 2024 11:21:20 +0000
Message-ID: <347274.patch.69fc5d93a58b@nixpkgs.nixlore.dev>
In-Reply-To: <347274@nixpkgs.nixlore.dev>
References: <347274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347274/commits/69fc5d93a58b43f050f8db56ac6985389b6dfa74
X-GitHub-Login: KSJ2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../version-management/git/default.nix        | 572 +++++++++++-------
 1 file changed, 349 insertions(+), 223 deletions(-)

diff --git a/pkgs/applications/version-management/git/default.nix b/pkgs/applications/version-management/git/default.nix
index a950be71fed2..7499ce6bd10c 100644
--- a/pkgs/applications/version-management/git/default.nix
+++ b/pkgs/applications/version-management/git/default.nix
@@ -1,27 +1,60 @@
-{ fetchurl, fetchpatch, lib, stdenv, buildPackages
-, curl, openssl, zlib, expat, perlPackages, python3, gettext, cpio
-, gnugrep, gnused, gawk, coreutils # needed at runtime by git-filter-branch etc
-, openssh, pcre2, bash
-, asciidoc, texinfo, xmlto, docbook2x, docbook_xsl, docbook_xml_dtd_45
-, libxslt, tcl, tk, makeWrapper, libiconv, libiconvReal
-, svnSupport ? false, subversionClient, perlLibs, smtpPerlLibs
-, perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform
-, nlsSupport ? true
-, osxkeychainSupport ? stdenv.hostPlatform.isDarwin
-, guiSupport ? false
-, withManual ? true
-, pythonSupport ? true
-, withpcre2 ? true
-, sendEmailSupport ? perlSupport
-, Security, CoreServices
-, nixosTests
-, withLibsecret ? false
-, pkg-config, glib, libsecret
-, gzip # needed at runtime by gitweb.cgi
-, withSsh ? false
-, sysctl
-, doInstallCheck ? !stdenv.hostPlatform.isDarwin  # extremely slow on darwin
-, tests
+{
+  asciidoc,
+  bash,
+  buildPackages,
+  CoreServices,
+  coreutils, # needed at runtime by git-filter-branch etc
+  cpio,
+  curl,
+  docbook2x,
+  docbook_xml_dtd_45,
+  docbook_xsl,
+  doInstallCheck ? !stdenv.hostPlatform.isDarwin, # extremely slow on darwin
+  expat,
+  fetchpatch,
+  fetchurl,
+  gawk,
+  gettext,
+  glib,
+  gnugrep,
+  gnused,
+  guiSupport ? false,
+  gzip, # needed at runtime by gitweb.cgi
+  lib,
+  libiconv,
+  libiconvReal,
+  libsecret,
+  libxslt,
+  makeWrapper,
+  nixosTests,
+  nlsSupport ? true,
+  openssh,
+  openssl,
+  osxkeychainSupport ? stdenv.hostPlatform.isDarwin,
+  pcre2,
+  perlLibs,
+  perlPackages,
+  perlSupport ? stdenv.buildPlatform == stdenv.hostPlatform,
+  pkg-config,
+  python3,
+  pythonSupport ? true,
+  Security,
+  sendEmailSupport ? perlSupport,
+  smtpPerlLibs,
+  stdenv,
+  subversionClient,
+  svnSupport ? false,
+  sysctl,
+  tcl,
+  tests,
+  texinfo,
+  tk,
+  withLibsecret ? false,
+  withManual ? true,
+  withpcre2 ? true,
+  withSsh ? false,
+  xmlto,
+  zlib,
 }:
 
 assert osxkeychainSupport -> stdenv.hostPlatform.isDarwin;
@@ -31,13 +64,23 @@ assert svnSupport -> perlSupport;
 let
   version = "2.47.0";
   svn = subversionClient.override { perlBindings = perlSupport; };
-  gitwebPerlLibs = with perlPackages; [ CGI HTMLParser CGIFast FCGI FCGIProcManager HTMLTagCloud ];
+  gitwebPerlLibs = with perlPackages; [
+    CGI
+    CGIFast
+    FCGI
+    FCGIProcManager
+    HTMLParser
+    HTMLTagCloud
+  ];
 in
 
 stdenv.mkDerivation (finalAttrs: {
-  pname = "git"
+  pname =
+    "git"
     + lib.optionalString svnSupport "-with-svn"
-    + lib.optionalString (!svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2) "-minimal";
+    + lib.optionalString (
+      !svnSupport && !guiSupport && !sendEmailSupport && !withManual && !pythonSupport && !withpcre2
+    ) "-minimal";
   inherit version;
 
   src = fetchurl {
@@ -52,102 +95,147 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  patches = [
-    ./docbook2texi.patch
-    ./git-sh-i18n.patch
-    ./git-send-email-honor-PATH.patch
-    ./installCheck-path.patch
-  ] ++ lib.optionals withSsh [
-    ./ssh-path.patch
-  ] ++ lib.optionals (guiSupport && stdenv.hostPlatform.isDarwin) [
-    # Needed to workaround an issue in macOS where gitk shows a empty window
-    # https://github.com/Homebrew/homebrew-core/issues/68798
-    # https://github.com/git/git/pull/944
-    (fetchpatch {
-      name = "gitk_check_main_window_visibility_before_waiting_for_it_to_show.patch";
-      url = "https://github.com/git/git/commit/1db62e44b7ec93b6654271ef34065b31496cd02e.patch";
-      hash = "sha256-ntvnrYFFsJ1Ebzc6vM9/AMFLHMS1THts73PIOG5DkQo=";
-    })
-  ];
+  patches =
+    [
+      ./docbook2texi.patch
+      ./git-sh-i18n.patch
+      ./git-send-email-honor-PATH.patch
+      ./installCheck-path.patch
+    ]
+    ++ lib.optionals withSsh [ ./ssh-path.patch ]
+    ++ lib.optionals (guiSupport && stdenv.hostPlatform.isDarwin) [
+      # Needed to workaround an issue in macOS where gitk shows a empty window
+      # https://github.com/Homebrew/homebrew-core/issues/68798
+      # https://github.com/git/git/pull/944
+      (fetchpatch {
+        name = "gitk_check_main_window_visibility_before_waiting_for_it_to_show.patch";
+        url = "https://github.com/git/git/commit/1db62e44b7ec93b6654271ef34065b31496cd02e.patch";
+        hash = "sha256-ntvnrYFFsJ1Ebzc6vM9/AMFLHMS1THts73PIOG5DkQo=";
+      })
+    ];
+
+  postPatch =
+    ''
+      # Fix references to gettext introduced by ./git-sh-i18n.patch
+      substituteInPlace git-sh-i18n.sh \
+          --subst-var-by gettext ${gettext}
 
-  postPatch = ''
-    # Fix references to gettext introduced by ./git-sh-i18n.patch
-    substituteInPlace git-sh-i18n.sh \
-        --subst-var-by gettext ${gettext}
-
-    # ensure we are using the correct shell when executing the test scripts
-    patchShebangs t/*.sh
-  '' + lib.optionalString withSsh ''
-    for x in connect.c git-gui/lib/remote_add.tcl ; do
-      substituteInPlace "$x" \
-        --subst-var-by ssh "${openssh}/bin/ssh"
-    done
-  '';
+      # ensure we are using the correct shell when executing the test scripts
+      patchShebangs t/*.sh
+    ''
+    + lib.optionalString withSsh ''
+      for x in connect.c git-gui/lib/remote_add.tcl ; do
+        substituteInPlace "$x" \
+          --subst-var-by ssh "${openssh}/bin/ssh"
+      done
+    '';
 
-  nativeBuildInputs = [ gettext perlPackages.perl makeWrapper pkg-config ]
-    ++ lib.optionals withManual [ asciidoc texinfo xmlto docbook2x
-         docbook_xsl docbook_xml_dtd_45 libxslt ];
-  buildInputs = [ curl openssl zlib expat cpio (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv) bash ]
+  nativeBuildInputs =
+    [
+      gettext
+      makeWrapper
+      perlPackages.perl
+      pkg-config
+    ]
+    ++ lib.optionals withManual [
+      asciidoc
+      docbook_xml_dtd_45
+      docbook_xsl
+      docbook2x
+      libxslt
+      texinfo
+      xmlto
+    ];
+  buildInputs =
+    [
+      bash
+      cpio
+      curl
+      expat
+      (if stdenv.hostPlatform.isFreeBSD then libiconvReal else libiconv)
+      openssl
+      zlib
+    ]
     ++ lib.optionals perlSupport [ perlPackages.perl ]
-    ++ lib.optionals guiSupport [tcl tk]
+    ++ lib.optionals guiSupport [
+      tcl
+      tk
+    ]
     ++ lib.optionals withpcre2 [ pcre2 ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security CoreServices ]
-    ++ lib.optionals withLibsecret [ glib libsecret ];
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      CoreServices
+      Security
+    ]
+    ++ lib.optionals withLibsecret [
+      glib
+      libsecret
+    ];
 
   # required to support pthread_cancel()
-  NIX_LDFLAGS = lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
-              + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
-
-  configureFlags = [
-    "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config"
-  ] ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    "ac_cv_fread_reads_directories=yes"
-    "ac_cv_snprintf_returns_bogus=no"
-    "ac_cv_iconv_omits_bom=no"
-  ];
+  NIX_LDFLAGS =
+    lib.optionalString (stdenv.cc.isGNU && stdenv.hostPlatform.libc == "glibc") "-lgcc_s"
+    + lib.optionalString (stdenv.hostPlatform.isFreeBSD) "-lthr";
+
+  configureFlags =
+    [ "ac_cv_prog_CURL_CONFIG=${lib.getDev curl}/bin/curl-config" ]
+    ++ lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
+      "ac_cv_fread_reads_directories=yes"
+      "ac_cv_snprintf_returns_bogus=no"
+      "ac_cv_iconv_omits_bom=no"
+    ];
 
   preBuild = ''
     makeFlagsArray+=( perllibdir=$out/$(perl -MConfig -wle 'print substr $Config{installsitelib}, 1 + length $Config{siteprefixexp}') )
   '';
 
-  makeFlags = [
-    "prefix=\${out}"
-  ]
-  # Git does not allow setting a shell separately for building and run-time.
-  # Therefore lets leave it at the default /bin/sh when cross-compiling
-  ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
-  ++ (if perlSupport then ["PERL_PATH=${perlPackages.perl}/bin/perl"] else ["NO_PERL=1"])
-  ++ (if pythonSupport then ["PYTHON_PATH=${python3}/bin/python"] else ["NO_PYTHON=1"])
-  ++ lib.optionals stdenv.hostPlatform.isSunOS ["INSTALL=install" "NO_INET_NTOP=" "NO_INET_PTON="]
-  ++ (if stdenv.hostPlatform.isDarwin then ["NO_APPLE_COMMON_CRYPTO=1"] else ["sysconfdir=/etc"])
-  ++ lib.optionals stdenv.hostPlatform.isMusl ["NO_SYS_POLL_H=1" "NO_GETTEXT=YesPlease"]
-  ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
-  ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
-  # git-gui refuses to start with the version of tk distributed with
-  # macOS Catalina. We can prevent git from building the .app bundle
-  # by specifying an invalid tk framework. The postInstall step will
-  # then ensure that git-gui uses tcl/tk from nixpkgs, which is an
-  # acceptable version.
-  #
-  # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
-  ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent"
-  ++ lib.optional (stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform != stdenv.buildPlatform) "uname_S=FreeBSD";
+  makeFlags =
+    [ "prefix=\${out}" ]
+    # Git does not allow setting a shell separately for building and run-time.
+    # Therefore lets leave it at the default /bin/sh when cross-compiling
+    ++ lib.optional (stdenv.buildPlatform == stdenv.hostPlatform) "SHELL_PATH=${stdenv.shell}"
+    ++ (if perlSupport then [ "PERL_PATH=${perlPackages.perl}/bin/perl" ] else [ "NO_PERL=1" ])
+    ++ (if pythonSupport then [ "PYTHON_PATH=${python3}/bin/python" ] else [ "NO_PYTHON=1" ])
+    ++ lib.optionals stdenv.hostPlatform.isSunOS [
+      "INSTALL=install"
+      "NO_INET_NTOP="
+      "NO_INET_PTON="
+    ]
+    ++ (if stdenv.hostPlatform.isDarwin then [ "NO_APPLE_COMMON_CRYPTO=1" ] else [ "sysconfdir=/etc" ])
+    ++ lib.optionals stdenv.hostPlatform.isMusl [
+      "NO_SYS_POLL_H=1"
+      "NO_GETTEXT=YesPlease"
+    ]
+    ++ lib.optional withpcre2 "USE_LIBPCRE2=1"
+    ++ lib.optional (!nlsSupport) "NO_GETTEXT=1"
+    # git-gui refuses to start with the version of tk distributed with
+    # macOS Catalina. We can prevent git from building the .app bundle
+    # by specifying an invalid tk framework. The postInstall step will
+    # then ensure that git-gui uses tcl/tk from nixpkgs, which is an
+    # acceptable version.
+    #
+    # See https://github.com/Homebrew/homebrew-core/commit/dfa3ccf1e7d3901e371b5140b935839ba9d8b706
+    ++ lib.optional stdenv.hostPlatform.isDarwin "TKFRAMEWORK=/nonexistent"
+    ++ lib.optional (
+      stdenv.hostPlatform.isFreeBSD && stdenv.hostPlatform != stdenv.buildPlatform
+    ) "uname_S=FreeBSD";
 
   disallowedReferences = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
     stdenv.shellPackage
   ];
 
-
-  postBuild = ''
-    make -C contrib/subtree
-  '' + (lib.optionalString perlSupport ''
-    make -C contrib/diff-highlight
-  '') + (lib.optionalString osxkeychainSupport ''
-    make -C contrib/credential/osxkeychain
-  '') + (lib.optionalString withLibsecret ''
-    make -C contrib/credential/libsecret
-  '');
-
+  postBuild =
+    ''
+      make -C contrib/subtree
+    ''
+    + (lib.optionalString perlSupport ''
+      make -C contrib/diff-highlight
+    '')
+    + (lib.optionalString osxkeychainSupport ''
+      make -C contrib/credential/osxkeychain
+    '')
+    + (lib.optionalString withLibsecret ''
+      make -C contrib/credential/libsecret
+    '');
 
   ## Install
 
@@ -156,15 +244,17 @@ stdenv.mkDerivation (finalAttrs: {
 
   installFlags = [ "NO_INSTALL_HARDLINKS=1" ];
 
-  preInstall = (lib.optionalString osxkeychainSupport ''
-    mkdir -p $out/bin
-    ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
-    rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
-  '') + (lib.optionalString withLibsecret ''
-    mkdir -p $out/bin
-    ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/bin/
-    rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
-  '');
+  preInstall =
+    (lib.optionalString osxkeychainSupport ''
+      mkdir -p $out/bin
+      ln -s $out/share/git/contrib/credential/osxkeychain/git-credential-osxkeychain $out/bin/
+      rm -f $PWD/contrib/credential/osxkeychain/git-credential-osxkeychain.o
+    '')
+    + (lib.optionalString withLibsecret ''
+      mkdir -p $out/bin
+      ln -s $out/share/git/contrib/credential/libsecret/git-credential-libsecret $out/bin/
+      rm -f $PWD/contrib/credential/libsecret/git-credential-libsecret.o
+    '');
 
   postInstall =
     ''
@@ -219,7 +309,8 @@ stdenv.mkDerivation (finalAttrs: {
       # HTTP(s) transports for pushing
       ln -s $out/libexec/git-core/git-http-backend $out/bin/git-http-backend
       ln -s $out/share/git/contrib/git-jump/git-jump $out/bin/git-jump
-    '' + lib.optionalString perlSupport ''
+    ''
+    + lib.optionalString perlSupport ''
       # wrap perl commands
       makeWrapper "$out/share/git/contrib/credential/netrc/git-credential-netrc.perl" $out/bin/git-credential-netrc \
                   --set PERL5LIB   "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath perlLibs}"
@@ -243,51 +334,68 @@ stdenv.mkDerivation (finalAttrs: {
       done
     ''
 
-   + (if svnSupport then ''
-        # wrap git-svn
-        wrapProgram $out/libexec/git-core/git-svn                                                                                \
-                     --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath (perlLibs ++ [svn.out])}" \
-                     --prefix PATH : "${svn.out}/bin" ''
-       else '' # replace git-svn by notification script
-        notSupported $out/libexec/git-core/git-svn
-     '')
-
-   + (if sendEmailSupport then ''
-        # wrap git-send-email
-        wrapProgram $out/libexec/git-core/git-send-email \
-                     --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath smtpPerlLibs}"
-      '' else ''
-        # replace git-send-email by notification script
-        notSupported $out/libexec/git-core/git-send-email
-      '')
-
-   + lib.optionalString withManual ''# Install man pages
-       make -j $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
-         -C Documentation ''
-
-   + (if guiSupport then ''
-       # Wrap Tcl/Tk programs
-       for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
-         sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
-                -e "s|exec wish|exec '${tk}/bin/wish'|g" \
-                "$out/$prog"
-       done
-       ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
-     '' else ''
-       # Don't wrap Tcl/Tk, replace them by notification scripts
-       for prog in bin/gitk libexec/git-core/git-gui; do
-         notSupported "$out/$prog"
-       done
-     '')
-   + lib.optionalString osxkeychainSupport ''
-    # enable git-credential-osxkeychain on darwin if desired (default)
-    mkdir -p $out/etc
-    cat > $out/etc/gitconfig << EOF
-    [credential]
-      helper = osxkeychain
-    EOF
-  '';
+    + (
+      if svnSupport then
+        ''
+          # wrap git-svn
+          wrapProgram $out/libexec/git-core/git-svn                                                                                \
+                       --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${
+                         perlPackages.makePerlPath (perlLibs ++ [ svn.out ])
+                       }" \
+                       --prefix PATH : "${svn.out}/bin" ''
+      else
+        ''
+          # replace git-svn by notification script
+                 notSupported $out/libexec/git-core/git-svn
+        ''
+    )
 
+    + (
+      if sendEmailSupport then
+        ''
+          # wrap git-send-email
+          wrapProgram $out/libexec/git-core/git-send-email \
+                       --set GITPERLLIB "$out/${perlPackages.perl.libPrefix}:${perlPackages.makePerlPath smtpPerlLibs}"
+        ''
+      else
+        ''
+          # replace git-send-email by notification script
+          notSupported $out/libexec/git-core/git-send-email
+        ''
+    )
+
+    + lib.optionalString withManual ''
+      # Install man pages
+             make -j $NIX_BUILD_CORES PERL_PATH="${buildPackages.perl}/bin/perl" cmd-list.made install install-html \
+               -C Documentation ''
+
+    + (
+      if guiSupport then
+        ''
+          # Wrap Tcl/Tk programs
+          for prog in bin/gitk libexec/git-core/{git-gui,git-citool,git-gui--askpass}; do
+            sed -i -e "s|exec 'wish'|exec '${tk}/bin/wish'|g" \
+                   -e "s|exec wish|exec '${tk}/bin/wish'|g" \
+                   "$out/$prog"
+          done
+          ln -s $out/share/git/contrib/completion/git-completion.bash $out/share/bash-completion/completions/gitk
+        ''
+      else
+        ''
+          # Don't wrap Tcl/Tk, replace them by notification scripts
+          for prog in bin/gitk libexec/git-core/git-gui; do
+            notSupported "$out/$prog"
+          done
+        ''
+    )
+    + lib.optionalString osxkeychainSupport ''
+      # enable git-credential-osxkeychain on darwin if desired (default)
+      mkdir -p $out/etc
+      cat > $out/etc/gitconfig << EOF
+      [credential]
+        helper = osxkeychain
+      EOF
+    '';
 
   ## InstallCheck
 
@@ -302,70 +410,83 @@ stdenv.mkDerivation (finalAttrs: {
     "PERL_PATH=${buildPackages.perl}/bin/perl"
   ];
 
-  nativeInstallCheckInputs = lib.optional (stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD) sysctl;
+  nativeInstallCheckInputs = lib.optional (
+    stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isFreeBSD
+  ) sysctl;
 
-  preInstallCheck = ''
-    installCheckFlagsArray+=(
-      GIT_PROVE_OPTS="--jobs $NIX_BUILD_CORES --failures --state=failed,save"
-      GIT_TEST_INSTALLED=$out/bin
-      ${lib.optionalString (!svnSupport) "NO_SVN_TESTS=y"}
-    )
+  preInstallCheck =
+    ''
+      installCheckFlagsArray+=(
+        GIT_PROVE_OPTS="--jobs $NIX_BUILD_CORES --failures --state=failed,save"
+        GIT_TEST_INSTALLED=$out/bin
+        ${lib.optionalString (!svnSupport) "NO_SVN_TESTS=y"}
+      )
+
+      function disable_test {
+        local test=$1 pattern=$2
+        if [ $# -eq 1 ]; then
+          mv t/{,skip-}$test.sh || true
+        else
+          sed -i t/$test.sh \
+            -e "/^\s*test_expect_.*$pattern/,/^\s*' *\$/{s/^/: #/}"
+        fi
+      }
 
-    function disable_test {
-      local test=$1 pattern=$2
-      if [ $# -eq 1 ]; then
-        mv t/{,skip-}$test.sh || true
-      else
-        sed -i t/$test.sh \
-          -e "/^\s*test_expect_.*$pattern/,/^\s*' *\$/{s/^/: #/}"
-      fi
-    }
-
-    # Shared permissions are forbidden in sandbox builds:
-    substituteInPlace t/test-lib.sh \
-      --replace "test_set_prereq POSIXPERM" ""
-    # TODO: Investigate while these still fail (without POSIXPERM):
-    # Tested to fail: 2.46.0
-    disable_test t0001-init 'shared overrides system'
-    # Tested to fail: 2.46.0
-    disable_test t0001-init 'init honors global core.sharedRepository'
-    # Tested to fail: 2.46.0
-    disable_test t1301-shared-repo
-    # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
-    disable_test t9902-completion
-
-    # Our patched gettext never fallbacks
-    disable_test t0201-gettext-fallbacks
-  '' + lib.optionalString (!sendEmailSupport) ''
-    # Disable sendmail tests
-    disable_test t9001-send-email
-  '' + ''
-    # Flaky tests:
-    disable_test t6421-merge-partial-clone
-
-    # Fails reproducibly on ZFS on Linux with formD normalization
-    disable_test t0021-conversion
-    disable_test t3910-mac-os-precompose
-  '' + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # XXX: Some tests added in 2.24.0 fail.
-    # Please try to re-enable on the next release.
-    disable_test t7816-grep-binary-pattern
-    # fail (as of 2.33.0)
-    #===(   18623;1208  8/?  224/?  2/? )= =fatal: Not a valid object name refs/tags/signed-empty
-    disable_test t6300-for-each-ref
-    # not ok 1 - populate workdir (with 2.33.1 on x86_64-darwin)
-    disable_test t5003-archive-zip
-  '' + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
-    disable_test t7527-builtin-fsmonitor
-  '' + lib.optionalString stdenv.hostPlatform.isMusl ''
-    # Test fails (as of 2.17.0, musl 1.1.19)
-    disable_test t3900-i18n-commit
-    # Fails largely due to assumptions about BOM
-    # Tested to fail: 2.18.0
-    disable_test t0028-working-tree-encoding
-  '';
+      # Shared permissions are forbidden in sandbox builds:
+      substituteInPlace t/test-lib.sh \
+        --replace "test_set_prereq POSIXPERM" ""
+      # TODO: Investigate while these still fail (without POSIXPERM):
+      # Tested to fail: 2.46.0
+      disable_test t0001-init 'shared overrides system'
+      # Tested to fail: 2.46.0
+      disable_test t0001-init 'init honors global core.sharedRepository'
+      # Tested to fail: 2.46.0
+      disable_test t1301-shared-repo
+      # /build/git-2.44.0/contrib/completion/git-completion.bash: line 452: compgen: command not found
+      disable_test t9902-completion
+
+      # Our patched gettext never fallbacks
+      disable_test t0201-gettext-fallbacks
+    ''
+    + lib.optionalString (!sendEmailSupport) ''
+      # Disable sendmail tests
+      disable_test t9001-send-email
+    ''
+    + ''
+      # Flaky tests:
+      disable_test t6421-merge-partial-clone
+
+      # Fails reproducibly on ZFS on Linux with formD normalization
+      disable_test t0021-conversion
+      disable_test t3910-mac-os-precompose
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # XXX: Some tests added in 2.24.0 fail.
+      # Please try to re-enable on the next release.
+      disable_test t7816-grep-binary-pattern
+      # fail (as of 2.33.0)
+      #===(   18623;1208  8/?  224/?  2/? )= =fatal: Not a valid object name refs/tags/signed-empty
+      disable_test t6300-for-each-ref
+      # not ok 1 - populate workdir (with 2.33.1 on x86_64-darwin)
+      disable_test t5003-archive-zip
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) ''
+      disable_test t7527-builtin-fsmonitor
+    ''
+    + lib.optionalString stdenv.hostPlatform.isMusl ''
+      # Test fails (as of 2.17.0, musl 1.1.19)
+      disable_test t3900-i18n-commit
+      # Fails largely due to assumptions about BOM
+      # Tested to fail: 2.18.0
+      disable_test t0028-working-tree-encoding
+    '';
 
-  stripDebugList = [ "lib" "libexec" "bin" "share/git/contrib/credential/libsecret" ];
+  stripDebugList = [
+    "bin"
+    "lib"
+    "libexec"
+    "share/git/contrib/credential/libsecret"
+  ];
 
   passthru = {
     shellPath = "/bin/git-shell";
@@ -390,7 +511,12 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ primeos wmertens globin kashw2 ];
+    maintainers = with lib.maintainers; [
+      globin
+      kashw2
+      primeos
+      wmertens
+    ];
     mainProgram = "git";
   };
 })
