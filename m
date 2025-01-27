From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] haskellPackages.filepath-bytestring: drop obsolete jailbreak
Date: Mon, 27 Jan 2025 13:33:02 +0000
Message-ID: <377308.patch.5eb33d2e5376@nixpkgs.nixlore.dev>
In-Reply-To: <377308@nixpkgs.nixlore.dev>
References: <377308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377308/commits/5eb33d2e5376233fb09502c79991acb8c9c231e2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 750292a8bb13..f763091524bb 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1975,14 +1975,6 @@ self: super: {
   # Missing test files in 1.8.1.0, fixed in 1.8.1.1
   sequence-formats = dontCheck super.sequence-formats;
 
-  # filepath-bytestring indicates via bounds which version it has been tested
-  # to be equivalent to. We can be somewhat sure that it's fine to relax the
-  # bounds since we run the equivalency test suite.
-  # The only behavioral change for 1.5.2.0.0 is a fix that's included in 1.4.100.4
-  # of upstream filepath anyways:
-  # https://git.joeyh.name/index.cgi/haskell-filepath-bytestring.git/commit/?id=c447335c01f819910bb8434b215356cee8e6ecfc
-  filepath-bytestring = doJailbreak super.filepath-bytestring;
-
   # Break out of overspecified constraint on QuickCheck.
   haddock-library = doJailbreak super.haddock-library;
 
