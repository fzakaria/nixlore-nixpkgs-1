From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-rebuild-ng: allow `withNix218` to be overriden
Date: Tue, 24 Jun 2025 22:48:20 +0000
Message-ID: <419711.patch.dde310ea75b1@nixpkgs.nixlore.dev>
In-Reply-To: <419711@nixpkgs.nixlore.dev>
References: <419711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419711/commits/dde310ea75b1b981810729737a45992bdc290a30
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`withNix218` controls if `nixos-rebuild-ng` is built with Nix 2.18+, so
it can use some features depending on newer version of Nix, for example
using `nix copy` instead of `nix-copy-closure` for more efficient copies
when both `--build-host` and `--target-host`. This is computed by
looking at the Nix derivation at compile time.

It is unlikely but it could happen that some specific use case an user
wants to use the Nix <2.18 path without actually using an older version
of Nix. For those cases we are exposing the `withNix218` as a derivation
parameter, so it can be overriden.

(cherry picked from commit 88fcdf4ef80148190465ff78c262d6d651813bb8)
---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index e29b7d924149..020b9ae7694a 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -15,6 +15,13 @@
   # Very long tmp dirs lead to "too long for Unix domain socket"
   # SSH ControlPath errors. Especially macOS sets long TMPDIR paths.
   withTmpdir ? if stdenv.hostPlatform.isDarwin then "/tmp" else null,
+  # This version is kind of arbitrary, we use some features that were
+  # implemented in newer versions of Nix, but not necessary 2.18.
+  # However, Lix is a fork of Nix 2.18, so this looks like a good version
+  # to cut specific functionality.
+  # ATTN: This currently doesn't disambiguate between Nix and Lix, so using this
+  # in a conditional needs careful checking against both Nix implementations.
+  withNix218 ? lib.versionAtLeast nix.version "2.18",
   # passthru.tests
   nixosTests,
   nixVersions,
@@ -23,13 +30,6 @@
 }:
 let
   executable = if withNgSuffix then "nixos-rebuild-ng" else "nixos-rebuild";
-  # This version is kind of arbitrary, we use some features that were
-  # implemented in newer versions of Nix, but not necessary 2.18.
-  # However, Lix is a fork of Nix 2.18, so this looks like a good version
-  # to cut specific functionality.
-  # ATTN: This currently doesn't disambiguate between Nix and Lix, so using this
-  # in a conditional needs careful checking against both Nix implementations.
-  withNix218 = lib.versionAtLeast nix.version "2.18";
 in
 python3Packages.buildPythonApplication rec {
   pname = "nixos-rebuild-ng";
