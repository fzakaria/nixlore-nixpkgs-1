From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] strip-nondeterminism: Add `updateScript`
Date: Mon, 17 Feb 2025 16:48:58 +0000
Message-ID: <382870.patch.201505e6b7e1@nixpkgs.nixlore.dev>
In-Reply-To: <382870@nixpkgs.nixlore.dev>
References: <382870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382870/commits/201505e6b7e1c996c63df3aa42403d191f3b42f7
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still won't be updated by r-ryantm because https://www.github.com/nix-community/nixpkgs-update/blob/ca25a2a7aaa94faeb209bf488c201b34dddcda27/src/Skiplist.hs#L161
---
 .../perl-modules/strip-nondeterminism/default.nix            | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/perl-modules/strip-nondeterminism/default.nix b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
index 29fa3f1dc900..65884a494404 100644
--- a/pkgs/development/perl-modules/strip-nondeterminism/default.nix
+++ b/pkgs/development/perl-modules/strip-nondeterminism/default.nix
@@ -8,6 +8,7 @@
   ArchiveCpio,
   SubOverride,
   shortenPerlShebang,
+  gitUpdater,
 }:
 
 buildPerlPackage rec {
@@ -64,6 +65,10 @@ buildPerlPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
   doInstallCheck = true;
 
+  passthru = {
+    updateScript = gitUpdater { };
+  };
+
   meta = with lib; {
     description = "Perl module for stripping bits of non-deterministic information";
     mainProgram = "strip-nondeterminism";
