From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tzdata: add postgresql as passthru test
Date: Sun, 23 Mar 2025 17:55:52 +0000
Message-ID: <392464.patch.a415fb41219b@nixpkgs.nixlore.dev>
In-Reply-To: <392464@nixpkgs.nixlore.dev>
References: <392464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392464/commits/a415fb41219bfd4765c788fc2e8b516e708fd807
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since tzdata updates repeatedly broke postgresql, let's make sure we
find out before merge.

(cherry picked from commit 54f6c33e9b4a4e1351d79e1916573b647b20cb33)
---
 pkgs/by-name/tz/tzdata/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/tz/tzdata/package.nix b/pkgs/by-name/tz/tzdata/package.nix
index 3d8498c447f6..9eb4289ec4d4 100644
--- a/pkgs/by-name/tz/tzdata/package.nix
+++ b/pkgs/by-name/tz/tzdata/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   buildPackages,
+  postgresql,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -82,6 +83,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./tzdata-setup-hook.sh;
 
+  # PostgreSQL is sensitive to tzdata updates, because the test-suite often breaks.
+  # Upstream provides patches very quickly, we just need to apply them until the next
+  # minor releases.
+  passthru.tests = postgresql;
+
   meta = with lib; {
     homepage = "http://www.iana.org/time-zones";
     description = "Database of current and historical time zones";
