From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix/avahi handle bogus services gracefully
Date: Sun, 24 Mar 2024 08:42:43 +0000
Message-ID: <298069.c2016737255@nixpkgs.nixlore.dev>
In-Reply-To: <298069@nixpkgs.nixlore.dev>
References: <298069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298069#issuecomment-2016737255
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that an alternate option is to use the [0.9-rc1](https://github.com/avahi/avahi/releases/tag/v0.9-rc1) release candidate, but I don't know what the policy for using pre-releases is.

Yeah, we do not typically use unstable versions unless cherry-picking patches becomes too much of a pain. And backporting such a significant version bumg to a stable NixOS version would require serious evaluation that I do not think is feasible with the resources we have.

> There were some build system changes like [avahi/avahi@9350e8e](https://github.com/avahi/avahi/commit/9350e8efce9955ea18ebf76dd5e8f18df1aea6ae) and [avahi/avahi@bc116c0](https://github.com/avahi/avahi/commit/bc116c05b15f1f478a40e47fe9fc68011cef1e50) that should probably affect the package though but I have to admit I'm not particularly familiar with NixOS packages so I'm not sure what should be changed.

The changes required to build from master are pretty minimal:

Details
```patch
--- a/pkgs/development/libraries/avahi/default.nix
+++ b/pkgs/development/libraries/avahi/default.nix
@@ -3,6 +3,7 @@
 , lib
 , stdenv
 , pkg-config
+, autoreconfHook
 , libdaemon
 , dbus
 , libpcap
@@ -10,6 +11,7 @@
 , gettext
 , glib
 , libiconv
+, systemdMinimal
 , libevent
 , nixosTests
 , gtk3Support ? false
@@ -25,67 +27,10 @@ stdenv.mkDerivation rec {
   pname = "avahi${lib.optionalString withLibdnssdCompat "-compat"}";
   version = "0.8";
 
-  src = fetchurl {
-    url = "https://github.com/lathiat/avahi/releases/download/v${version}/avahi-${version}.tar.gz";
-    sha256 = "1npdixwxxn3s9q1f365x9n9rc5xgfz39hxf23faqvlrklgbhj0q6";
-  };
+  src = ~/Projects/avahi;
 
   outputs = [ "out" "dev" "man" ];
 
-  patches = [
-    # CVE-2021-36217 / CVE-2021-3502
-    (fetchpatch {
-      name = "CVE-2021-3502.patch";
-      url = "https://github.com/lathiat/avahi/commit/9d31939e55280a733d930b15ac9e4dda4497680c.patch";
-      sha256 = "sha256-BXWmrLWUvDxKPoIPRFBpMS3T4gijRw0J+rndp6iDybU=";
-    })
-    # CVE-2021-3468
-    (fetchpatch {
-      name = "CVE-2021-3468.patch";
-      url = "https://github.com/lathiat/avahi/commit/447affe29991ee99c6b9732fc5f2c1048a611d3b.patch";
-      sha256 = "sha256-qWaCU1ZkCg2PmijNto7t8E3pYRN/36/9FrG8okd6Gu8=";
-    })
-    (fetchpatch {
-      name = "CVE-2023-1981.patch";
-      url = "https://github.com/lathiat/avahi/commit/a2696da2f2c50ac43b6c4903f72290d5c3fa9f6f.patch";
-      sha256 = "sha256-BEYFGCnQngp+OpiKIY/oaKygX7isAnxJpUPCUvg+efc=";
-    })
-    # CVE-2023-38470
-    # https://github.com/lathiat/avahi/pull/457 merged Sep 19
-    (fetchpatch {
-      name = "CVE-2023-38470.patch";
-      url = "https://github.com/lathiat/avahi/commit/94cb6489114636940ac683515417990b55b5d66c.patch";
-      sha256 = "sha256-Fanh9bvz+uknr5pAmltqijuUAZIG39JR2Lyq5zGKJ58=";
-    })
-    # CVE-2023-38473
-    # https://github.com/lathiat/avahi/pull/486 merged Oct 18
-    (fetchpatch {
-      name = "CVE-2023-38473.patch";
-      url = "https://github.com/lathiat/avahi/commit/b448c9f771bada14ae8de175695a9729f8646797.patch";
-      sha256 = "sha256-/ZVhsBkf70vjDWWG5KXxvGXIpLOZUXdRkn3413iSlnI=";
-    })
-    # CVE-2023-38472
-    # https://github.com/lathiat/avahi/pull/490 merged Oct 19
-    (fetchpatch {
-      name = "CVE-2023-38472.patch";
-      url = "https://github.com/lathiat/avahi/commit/b024ae5749f4aeba03478e6391687c3c9c8dee40.patch";
-      sha256 = "sha256-FjR8fmhevgdxR9JQ5iBLFXK0ILp2OZQ8Oo9IKjefCqk=";
-    })
-    # CVE-2023-38471
-    # https://github.com/lathiat/avahi/pull/494 merged Oct 24
-    (fetchpatch {
-      name = "CVE-2023-38471.patch";
-      url = "https://github.com/lathiat/avahi/commit/894f085f402e023a98cbb6f5a3d117bd88d93b09.patch";
-      sha256 = "sha256-4dG+5ZHDa+A4/CszYS8uXWlpmA89m7/jhbZ7rheMs7U=";
-    })
-    # https://github.com/lathiat/avahi/pull/499 merged Oct 25
-    # (but with the changes to '.github/workflows/smoke-tests.sh removed)
-    ./CVE-2023-38471-2.patch
-    # CVE-2023-38469
-    # https://github.com/lathiat/avahi/pull/500 merged Oct 25
-    # (but with the changes to '.github/workflows/smoke-tests.sh removed)
-    ./CVE-2023-38469.patch
-  ];
 
   depsBuildBuild = [
     pkg-config
@@ -93,6 +38,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     pkg-config
+    autoreconfHook
     gettext
     glib
   ];
@@ -103,6 +49,7 @@ stdenv.mkDerivation rec {
     glib
     expat
     libiconv
+    systemdMinimal
     libevent
   ] ++ lib.optionals stdenv.isFreeBSD [
     libpcap
@@ -121,6 +68,9 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--disable-gdbm"
     "--disable-mono"
+    # We do not have xmltoman packaged
+    "--disable-xmltoman"
+    "--disable-manpages"
     # Use non-deprecated path https://github.com/lathiat/avahi/pull/376
     "--with-dbus-sys=${placeholder "out"}/share/dbus-1/system.d"
     (lib.enableFeature gtk3Support "gtk3")
@@ -142,7 +92,7 @@ stdenv.mkDerivation rec {
   installFlags = [
     # Override directories to install into the package.
     # Replace with runstatedir once is merged https://github.com/lathiat/avahi/pull/377
-    "avahi_runtime_dir=${placeholder "out"}/run"
+    "runstatedir=${placeholder "out"}/run"
     "sysconfdir=${placeholder "out"}/etc"
   ];
 
```
