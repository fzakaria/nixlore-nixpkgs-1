From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] sydbox: 2.2.0 -> 3.28.3
Date: Fri, 22 Nov 2024 06:14:02 +0000
Message-ID: <358071.patch.86e7ae31a2e0@nixpkgs.nixlore.dev>
In-Reply-To: <358071@nixpkgs.nixlore.dev>
References: <358071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358071/commits/86e7ae31a2e0635317ad86063447ae6a530ea850
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.exherbo.org/sydbox/sydbox/-/blob/v3.28.3/ChangeLog.md?ref_type=tags#3283
(cherry picked from commit 6272893175fc2a09a1392a414e8f6822ef3f4195)
---
 pkgs/by-name/sy/sydbox/package.nix | 106 ++++++++++++-----------------
 1 file changed, 42 insertions(+), 64 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index a5566dda5657..d29fed0acbb2 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -1,93 +1,71 @@
 {
   lib,
-  stdenv,
-  autoreconfHook,
-  docbook_xml_dtd_42,
-  docbook_xsl,
-  fetchurl,
-  gnumake,
+  fetchFromGitLab,
   libseccomp,
-  libunwind,
-  libxslt,
-  perl,
+  mandoc,
   pkg-config,
-  python3,
-  which,
-  debugBuild ? false,
-  installTests ? true,
+  rustPlatform,
+  scdoc,
 }:
 
-stdenv.mkDerivation rec {
-  pname = "sydbox-1";
-  version = "2.2.0";
+rustPlatform.buildRustPackage rec {
+  pname = "sydbox";
+  version = "3.28.3";
 
   outputs = [
     "out"
-    "dev"
     "man"
-    "doc"
-  ] ++ lib.optional installTests "installedTests";
+  ];
 
-  src = fetchurl {
-    url = "https://git.exherbo.org/${pname}.git/snapshot/${pname}-${version}.tar.xz";
-    sha256 = "0664myrrzbvsw73q5b7cqwgv4hl9a7vkm642s1r96gaxm16jk0z7";
+  src = fetchFromGitLab {
+    domain = "gitlab.exherbo.org";
+    owner = "Sydbox";
+    repo = "sydbox";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-9IegNFkOWYt+jdpN0rk4S/qyD/NSPaSqmFnMmCl/3Tk=";
   };
 
+  cargoHash = "sha256-6/D//mkPDRW01SCLmQGWwFCClZ84aJUPhleWGVCJaKM=";
+
   nativeBuildInputs = [
+    mandoc
     pkg-config
-    autoreconfHook
-    python3
-    perl
-    libxslt.bin
-    docbook_xsl
-    docbook_xml_dtd_42
+    scdoc
   ];
 
-  buildInputs =
-    [
-      libseccomp
-    ]
-    ++ lib.optional debugBuild libunwind
-    ++ lib.optionals installTests [
-      gnumake
-      python3
-      perl
-      which
-    ];
+  buildInputs = [ libseccomp ];
 
-  enableParallelBuilding = true;
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
 
-  configureFlags =
-    [ ]
-    ++ lib.optionals installTests [
-      "--enable-installed-tests"
-      "--libexecdir=${placeholder "installedTests"}/libexec"
-    ]
-    ++ lib.optional debugBuild "--enable-debug";
+  checkFlags = [
+    # rm -rf tmpdir: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+    "--skip=fs::tests::test_relative_symlink_resolution"
+    # Failed to write C source file!: Os { code: 13, kind: PermissionDenied, message: "Permission denied" }
+    "--skip=proc::tests::test_proc_set_at_secure_test_32bit_dynamic"
+    # /bin/false: Os { code: 2, kind: NotFound, message: "No such file or directory" }
+    "--skip=syd_test"
 
-  makeFlags = [ "SYD_INCLUDEDIR=${stdenv.cc.libc.dev}/include" ];
+    # Endlessly stall. Maybe a sandbox issue?
+    "--skip=caps"
+    "--skip=landlock::compat::Compatible::set_compatibility"
+    "--skip=landlock::fs::PathBeneath"
+    "--skip=landlock::fs::PathFd"
+    "--skip=landlock::fs::path_beneath_rules"
+    "--skip=proc::proc_cmdline"
+    "--skip=proc::proc_comm"
+  ];
 
-  doCheck = true;
-  checkPhase = ''
-    # Many of the regular test cases in t/ do not work inside the build sandbox
-    make -C syd check
-  '';
+  # TODO: Have these directories be created upstream similar to the vim files
+  postInstall = ''
+    mkdir -p $out/share/man/man{1,2,5,7}
 
-  postInstall =
-    if installTests then
-      ''
-        moveToOutput bin/syd-test $installedTests
-      ''
-    else
-      ''
-        # Tests are installed despite --disable-installed-tests
-        rm -r $out/bin/syd-test $out/libexec
-      '';
+    make $makeFlags install-{man,vim}
+  '';
 
   meta = with lib; {
     homepage = "https://sydbox.exherbo.org/";
     description = "seccomp-based application sandbox";
-    license = licenses.gpl2Only;
+    license = licenses.gpl3Plus;
     platforms = platforms.linux;
     maintainers = with maintainers; [ mvs ];
   };
