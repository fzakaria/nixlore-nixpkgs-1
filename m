From: "augustomelo" <augustomelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jdk: 21.0.5+11 -> 21.0.6+7
Date: Mon, 03 Feb 2025 13:52:48 +0000
Message-ID: <379073.c2631067526@nixpkgs.nixlore.dev>
In-Reply-To: <379073@nixpkgs.nixlore.dev>
References: <379073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379073#issuecomment-2631067526
X-GitHub-Login: augustomelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried to build this locally, but I am not sure if I am doing it right or if it is a problem with the derivation:
```
cd ./nixpkgs/pkgs/development/compilers/openjdk
nix-build -K -E 'with import <nixpkgs> {}; callPackage ./generic.nix { featureVersion="21"; }'

....

configure: Found potential Boot JDK using configure arguments
configure: error: The path given by --with-boot-jdk does not contain a valid Boot JDK
configure: Potential Boot JDK found at /nix/store/9frkwhpmjq9qbx3qm72i0bj8nwy6kxrn-temurin-bin-21.0.4 is not a working JDK; ignoring
configure: Output from java -version was: #
# A fatal error has been detected by the Java Runtime Environment:
#
#  SIGILL (0x4) at pc=0x0000ffffdfd3fc5c, pid=1045, tid=1046
#
# JRE version:  (21.0.4+7) (build )
# Java VM: OpenJDK 64-Bit Server VM (21.0.4+7-LTS, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-aarch64)
# Problematic frame:
# j  java.lang.System.registerNatives()V+0 java.base@21.0.4
#
# Core dump will be written. Default location: Core dumps may be processed with "/nix/store/kvqawn2a8n5c5jibjy3ca8bh1fqpq4rb-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /build/source/core.1045)
#
# An error report file with more information is saved as:
# /build/source/hs_err_pid1045.log
[0.025s][warning][os] Loading hsdis library failed
#
# The crash happened outside the Java Virtual Machine in native code.
# See problematic frame for where to report the bug.
#
configure exiting with result code 1
note: keeping build directory '/tmp/nix-build-openjdk-21.0.6+7.drv-2/build'
error: builder for '/nix/store/drmjrnwylpsfh1qn38nyixapgz2953xb-openjdk-21.0.6+7.drv' failed with exit code 1;
       last 25 log lines:
       > checking for --with-macosx-bundle-build-version... 7, default
       > checking for version string... 21.0.6+7-nixos
       > configure: Found potential Boot JDK using configure arguments
       > configure: error: The path given by --with-boot-jdk does not contain a valid Boot JDK
       > configure: Potential Boot JDK found at /nix/store/9frkwhpmjq9qbx3qm72i0bj8nwy6kxrn-temurin-bin-21.0.4 is not a working JDK; ignoring
       > configure: Output from java -version was: #
       > # A fatal error has been detected by the Java Runtime Environment:
       > #
       > #  SIGILL (0x4) at pc=0x0000ffffdfd3fc5c, pid=1045, tid=1046
       > #
       > # JRE version:  (21.0.4+7) (build )
       > # Java VM: OpenJDK 64-Bit Server VM (21.0.4+7-LTS, mixed mode, sharing, tiered, compressed oops, compressed class ptrs, g1 gc, linux-aarch64)
       > # Problematic frame:
       > # j  java.lang.System.registerNatives()V+0 java.base@21.0.4
       > #
       > # Core dump will be written. Default location: Core dumps may be processed with "/nix/store/kvqawn2a8n5c5jibjy3ca8bh1fqpq4rb-systemd/lib/systemd/systemd-coredump %P %u %g %s %t %c %h" (or dumping to /build/source/core.1045)
       > #
       > # An error report file with more information is saved as:
       > # /build/source/hs_err_pid1045.log
       > [0.025s][warning][os] Loading hsdis library failed
       > #
       > # The crash happened outside the Java Virtual Machine in native code.
       > # See problematic frame for where to report the bug.
       > #
       > configure exiting with result code 1
       For full logs, run 'nix log /nix/store/drmjrnwylpsfh1qn38nyixapgz2953xb-openjdk-21.0.6+7.drv'
```
