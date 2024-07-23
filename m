From: "Benno Bielmeier" <nix@bbenno.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] graylog: refactor hash attribute
Date: Tue, 23 Jul 2024 20:00:24 +0000
Message-ID: <329492.patch.26805db73c4e@nixpkgs.nixlore.dev>
In-Reply-To: <329492@nixpkgs.nixlore.dev>
References: <329492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329492/commits/26805db73c4e67c9f66cb5553ab53e4b582cbcd7
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rel: https://github.com/NixOS/nixpkgs/pull/310349/files#r1597704399
(cherry picked from commit 7a8a2eead7072ad66fb203eac21cb9d8d86ac110)
---
 pkgs/tools/misc/graylog/5.1.nix     | 2 +-
 pkgs/tools/misc/graylog/5.2.nix     | 2 +-
 pkgs/tools/misc/graylog/6.0.nix     | 2 +-
 pkgs/tools/misc/graylog/graylog.nix | 4 ++--
 4 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/tools/misc/graylog/5.1.nix b/pkgs/tools/misc/graylog/5.1.nix
index 3aa1b06744c8..859fab5755ad 100644
--- a/pkgs/tools/misc/graylog/5.1.nix
+++ b/pkgs/tools/misc/graylog/5.1.nix
@@ -3,7 +3,7 @@ let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
   version = "5.1.13";
-  sha256 = "sha256-qjNJ51EbPjtDR5h4DElpSblj/c8WarXxPfcLTuTx5AQ=";
+  hash = "sha256-qjNJ51EbPjtDR5h4DElpSblj/c8WarXxPfcLTuTx5AQ=";
   maintainers = [ lib.maintainers.f2k1de ];
   license = lib.licenses.sspl;
 }
diff --git a/pkgs/tools/misc/graylog/5.2.nix b/pkgs/tools/misc/graylog/5.2.nix
index 1247214e9753..e70ac7c4663e 100644
--- a/pkgs/tools/misc/graylog/5.2.nix
+++ b/pkgs/tools/misc/graylog/5.2.nix
@@ -3,7 +3,7 @@ let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
   version = "5.2.7";
-  sha256 = "sha256-so9IHX0r3dmj5wLrLtQgrcXk+hu6E8/1d7wJu1XDcVA=";
+  hash = "sha256-so9IHX0r3dmj5wLrLtQgrcXk+hu6E8/1d7wJu1XDcVA=";
   maintainers = [ lib.maintainers.f2k1de ];
   license = lib.licenses.sspl;
 }
diff --git a/pkgs/tools/misc/graylog/6.0.nix b/pkgs/tools/misc/graylog/6.0.nix
index ea8d2cddeb4f..eab48ab27be8 100644
--- a/pkgs/tools/misc/graylog/6.0.nix
+++ b/pkgs/tools/misc/graylog/6.0.nix
@@ -3,7 +3,7 @@ let
   buildGraylog = callPackage ./graylog.nix {};
 in buildGraylog {
   version = "6.0.4";
-  sha256 = "sha256-PU7AepIRwx7FibBkZaQUWUy3v2MeM7cS77FH28aj8I8=";
+  hash = "sha256-PU7AepIRwx7FibBkZaQUWUy3v2MeM7cS77FH28aj8I8=";
   maintainers = with lib.maintainers; [ bbenno ];
   license = lib.licenses.sspl;
 }
diff --git a/pkgs/tools/misc/graylog/graylog.nix b/pkgs/tools/misc/graylog/graylog.nix
index 4608d6fa3f57..d8881cb00fe4 100644
--- a/pkgs/tools/misc/graylog/graylog.nix
+++ b/pkgs/tools/misc/graylog/graylog.nix
@@ -1,13 +1,13 @@
 { lib, stdenv, fetchurl, makeWrapper, openjdk11_headless, openjdk17_headless, systemd, nixosTests}:
 
-{ version, sha256, maintainers, license }:
+{ version, hash, maintainers, license }:
 stdenv.mkDerivation rec {
   pname = "graylog_${lib.versions.majorMinor version}";
   inherit version;
 
   src = fetchurl {
     url = "https://packages.graylog2.org/releases/graylog/graylog-${version}.tgz";
-    inherit sha256;
+    inherit hash;
   };
 
   dontBuild = true;
