From: "Raghav Sood" <r@raghavsood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] flyctl: do not run tests with the flags used by the build
Date: Wed, 19 Jun 2024 18:41:57 +0000
Message-ID: <321090.patch.a54fbc8a60c2@nixpkgs.nixlore.dev>
In-Reply-To: <321090@nixpkgs.nixlore.dev>
References: <321090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321090/commits/a54fbc8a60c295e192f748d6c6c4ac621c5735f5
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/flyctl/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/flyctl/default.nix b/pkgs/development/web/flyctl/default.nix
index de2b1ab03e8c..80af59855ce7 100644
--- a/pkgs/development/web/flyctl/default.nix
+++ b/pkgs/development/web/flyctl/default.nix
@@ -35,12 +35,14 @@ buildGoModule rec {
   '';
 
   # We override checkPhase to be able to test ./... while using subPackages
+  # Temporary fix for https://github.com/superfly/flyctl/issues/3642. We
+  # should go back to buildGoDir instead of go test once that is resolved.
   checkPhase = ''
     runHook preCheck
     # We do not set trimpath for tests, in case they reference test assets
     export GOFLAGS=''${GOFLAGS//-trimpath/}
 
-    buildGoDir test ./...
+    go test ./...
 
     runHook postCheck
   '';
