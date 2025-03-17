From: =?utf-8?q?Gabriel_Ostroluck=C3=BD?= <gabriel.ostrolucky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] perl buildPerlPackage: use patchShebangs by default
Date: Mon, 17 Mar 2025 20:02:54 +0000
Message-ID: <390744.patch.536822567340@nixpkgs.nixlore.dev>
In-Reply-To: <390744@nixpkgs.nixlore.dev>
References: <390744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390744/commits/5368225673400136286646c3ce5288648bab366f
X-GitHub-Login: ostrolucky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/perl-modules/generic/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/perl-modules/generic/default.nix b/pkgs/development/perl-modules/generic/default.nix
index 583a8c862ceb..2f478cf42f9e 100644
--- a/pkgs/development/perl-modules/generic/default.nix
+++ b/pkgs/development/perl-modules/generic/default.nix
@@ -35,6 +35,8 @@
 
   env ? { },
 
+  postPatch ? "patchShebangs .",
+
   ...
 }@attrs:
 
@@ -66,6 +68,7 @@ lib.throwIf (attrs ? name)
             doCheck
             checkTarget
             enableParallelBuilding
+            postPatch
             ;
           env = {
             inherit PERL_AUTOINSTALL AUTOMATED_TESTING PERL_USE_UNSAFE_INC;
