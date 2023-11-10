From: "maralorn" <mail@maralorn.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/66] haskell-language-server: Add toplevel jobs for all ghc versions
Date: Fri, 10 Nov 2023 11:43:14 +0000
Message-ID: <266650.patch.46175bc01df4@nixpkgs.nixlore.dev>
In-Reply-To: <266650@nixpkgs.nixlore.dev>
References: <266650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266650/commits/46175bc01df41531e33dbb2123f63b2ddc466650
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix    | 4 ++++
 pkgs/top-level/release-haskell.nix | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c5e14fa9ddc..0e8243cbc3fe 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9114,6 +9114,10 @@ with pkgs;
   hash-slinger = callPackage ../tools/security/hash-slinger { };
 
   haskell-language-server = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { };
+  haskell-language-server-ghc-9_0 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "90" ]; };
+  haskell-language-server-ghc-9_2 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "92" ]; };
+  haskell-language-server-ghc-9_4 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "94" ]; };
+  haskell-language-server-ghc-9_6 = callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix { supportedGhcVersions = [ "96" ]; };
 
   hassil = with python3Packages; toPythonApplication hassil;
 
diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index 4da9f03952af..7bb0ed5a63ea 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -295,6 +295,10 @@ let
         hadolint
         haskell-ci
         haskell-language-server
+        haskell-language-server-ghc-9_0
+        haskell-language-server-ghc-9_2
+        haskell-language-server-ghc-9_4
+        haskell-language-server-ghc-9_6
         hasura-graphql-engine
         hci
         hercules-ci-agent
