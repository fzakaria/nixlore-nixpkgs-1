From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] pkgs/development/interpreters/octave/hooks: remove unused hook file
Date: Sat, 16 Nov 2024 03:07:51 +0000
Message-ID: <356338.patch.63f26920c7fa@nixpkgs.nixlore.dev>
In-Reply-To: <356338@nixpkgs.nixlore.dev>
References: <356338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356338/commits/63f26920c7fad7a7b8458bf64f77f6629fa564cd
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was added as a duplicate in
481e1d3a77e1933d82fc66b78f7b2b42fdce91d7 but never referenced.

(cherry picked from commit c9d880432a0d932d9f57149f26c50dfeb977d22e)
---
 ...ctave-write-required-octave-packages-hook.sh | 17 -----------------
 1 file changed, 17 deletions(-)
 delete mode 100644 pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh

diff --git a/pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh b/pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh
deleted file mode 100644
index fb808485a36a..000000000000
--- a/pkgs/development/interpreters/octave/hooks/octave-write-required-octave-packages-hook.sh
+++ /dev/null
@@ -1,17 +0,0 @@
-# Setup hook for writing octave packages that are run-time dependencies for
-# another package to a nix-support file.
-# `echo`s the full path name to the package derivation that is required.
-echo "Sourcing octave-write-required-octave-packages-hook.sh"
-
-octaveWriteRequiredOctavePackagesPhase() {
-    echo "Executing octaveWriteRequiredOctavePackagesPhase"
-
-    mkdir -p $out/nix-support
-    echo ${requiredOctavePackages} > $out/nix-support/required-octave-packages
-}
-
-# Yes its a bit long...
-if [ -z "${dontWriteRequiredOctavePackagesPhase-}" ]; then
-    echo "Using octaveWriteRequiredOctavePackagesPhase"
-    appendToVar preDistPhases octaveWriteRequiredOctavePackagesPhase
-fi
