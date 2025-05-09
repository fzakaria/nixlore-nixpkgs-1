From: "Kristian Krsnik" <git@krsnik.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] typstPackages: skip unpack phase
Date: Fri, 09 May 2025 18:34:45 +0000
Message-ID: <405676.patch.58afedf4681f@nixpkgs.nixlore.dev>
In-Reply-To: <405676@nixpkgs.nixlore.dev>
References: <405676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405676/commits/58afedf4681f9376434e4dffea168cb077afd966
X-GitHub-Login: Krsnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some typst packages include a Makefile for unit tests, which break the
builds.
Since typst packages are just static files no attempt should be made to
build them.
---
 pkgs/build-support/build-typst-package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
index 47e35251be20..9fb9ddf48674 100644
--- a/pkgs/build-support/build-typst-package.nix
+++ b/pkgs/build-support/build-typst-package.nix
@@ -40,6 +40,8 @@ lib.extendMkDerivation {
     {
       name = "typst-package-${finalAttrs.pname}-${finalAttrs.version}";
 
+      dontUnpack = true;
+
       installPhase =
         let
           outDir = "$out/lib/typst-packages/${finalAttrs.pname}/${finalAttrs.version}";
