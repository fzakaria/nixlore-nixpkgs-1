From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/28] haskellPackages.threadscope: add TODO
Date: Mon, 10 Feb 2025 22:10:12 +0000
Message-ID: <381006.patch.6eb4ef29eeb9@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/6eb4ef29eeb91bfc4703deee1a57e0d1dff641a1
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can probably be removed by now, but can't confirm due to failing
build of gtk on staging.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7bde1923511a..02890040f61e 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -381,6 +381,7 @@ self: super: {
   ] super.gitit;
 
   # 2024-03-10: Maintainance stalled, fixes unmerged: https://github.com/haskell/ThreadScope/pull/130
+  # TODO: Confirm whether this can be removed once gtk is fixed on staging.
   threadscope = overrideCabal (drv: {
     prePatch = drv.prePatch or "" + ''
       ${pkgs.buildPackages.dos2unix}/bin/dos2unix *.cabal
