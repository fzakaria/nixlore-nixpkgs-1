From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixos/all-tests: Rely on general hydraPlatforms override
Date: Fri, 09 May 2025 14:20:01 +0000
Message-ID: <405599.patch.a8dedd3d97e8@nixpkgs.nixlore.dev>
In-Reply-To: <405599@nixpkgs.nixlore.dev>
References: <405599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405599/commits/a8dedd3d97e85d66c577b2f7c1eae34977b4c887
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is documented to be about `hydra.nixos.org`, so this is actually
acceptable.
If your own hydra can do it, you may set `meta.hydraPlatforms` in
your tests if you want that. (e.g. set it in a common module that's
imported in all your tests)
---
 nixos/tests/all-tests.nix | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 4d7fc2ab0d53..22058134ecb2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -90,22 +90,12 @@ let
 
   inherit
     (rec {
-
-      metaModule = {
-        _file = "${__curPos.file}##metaModule";
-        meta = {
-          # Infra issue: virtualization on darwin doesn't seem to work yet.
-          hydraPlatforms = platforms.linux;
-        };
-      };
-
       doRunTest =
         arg:
         ((import ../lib/testing-python.nix { inherit system pkgs; }).evalTest {
           imports = [
             arg
             readOnlyPkgs
-            metaModule
           ];
         }).config.result;
       findTests =
