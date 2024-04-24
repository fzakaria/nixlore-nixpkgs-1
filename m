From: =?utf-8?q?Karel_Ko=C4=8D=C3=AD?= <cynerd@email.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsForCross: add a way to create custom cross system package set
Date: Wed, 24 Apr 2024 19:59:40 +0000
Message-ID: <306625.patch.fba6fde650c1@nixpkgs.nixlore.dev>
In-Reply-To: <306625@nixpkgs.nixlore.dev>
References: <306625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306625/commits/fba6fde650c1147c6147a625d544338c525a2193
X-GitHub-Login: Cynerd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package set pkgsCross provides a lot of platforms but still that is not
enough. My use case is for armv7e-m but instead of adding that this
might be more generic approach. The less used platforms can be just
simply declared on demand.
---
 pkgs/top-level/stage.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 3b84026b4696..bb99fc547fc6 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -190,6 +190,9 @@ let
                               nixpkgsFun { inherit crossSystem; })
                               lib.systems.examples;
 
+    # Like pkgsCross but allows caller to specify custom crossSystem.
+    pkgsForCross = crossSystem: nixpkgsFun { inherit crossSystem; };
+
     pkgsLLVM = nixpkgsFun {
       overlays = [
         (self': super': {
