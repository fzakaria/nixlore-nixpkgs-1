From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/nimdow: module updates
Date: Sun, 17 Mar 2024 11:17:17 +0000
Message-ID: <296479.r1941438900@nixpkgs.nixlore.dev>
In-Reply-To: <296479@nixpkgs.nixlore.dev>
References: <296479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296479#pullrequestreview-1941438900
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good!

Could you add a `passthru.tests` reference to `nixosTests.nimdow` in the `nimdow` derivation? In that way, ofborg and other tools would run these tests for new updates.

Should be something like:
```diff
diff --git a/pkgs/by-name/ni/nimdow/package.nix b/pkgs/by-name/ni/nimdow/package.nix
index a77fb05298b7..b4c2842f573f 100644
--- a/pkgs/by-name/ni/nimdow/package.nix
+++ b/pkgs/by-name/ni/nimdow/package.nix
@@ -1,4 +1,4 @@
-{ lib, buildNimPackage, fetchFromGitHub, testers }:
+{ lib, buildNimPackage, fetchFromGitHub, testers, nixosTests }:

 buildNimPackage (finalAttrs: {
   pname = "nimdow";
@@ -30,6 +30,8 @@ buildNimPackage (finalAttrs: {
     version = "v${finalAttrs.version}";
   };

+  passthru.tests.nimdow = nixosTests.nimdow;
+
   meta = with lib;
     finalAttrs.src.meta // {
       description = "Nim based tiling window manager";
```
