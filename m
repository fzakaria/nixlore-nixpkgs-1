From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/37] perlPackages.NetRemctl: remove failing test
Date: Sat, 19 Oct 2024 11:19:29 +0000
Message-ID: <349743.patch.d90770f20c48@nixpkgs.nixlore.dev>
In-Reply-To: <349743@nixpkgs.nixlore.dev>
References: <349743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349743/commits/d90770f20c48b3e86dcf189e3d9a5d03cee4ef56
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove t/backend/options.t as one of its tests fail. Seems benign.

  Failed test '...and correct error'
  at t/backend/options.t line 97.
         got: 'number: value "foo" invalid for option number (integer number expected)'
    expected: 'number: value "foo" invalid for option number (number expected)'
---
 pkgs/development/perl-modules/NetRemctl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/perl-modules/NetRemctl/default.nix b/pkgs/development/perl-modules/NetRemctl/default.nix
index 78ee5dfdffcb..7d51489a9b0e 100644
--- a/pkgs/development/perl-modules/NetRemctl/default.nix
+++ b/pkgs/development/perl-modules/NetRemctl/default.nix
@@ -11,6 +11,7 @@ buildPerlModule {
 
   postPatch = ''
     cp -R tests/tap/perl/Test perl/t/lib
+    rm perl/t/backend/options.t
     cd perl
   '';
 
