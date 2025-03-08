From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] fix(zarf): remove build date
Date: Sat, 08 Mar 2025 19:06:19 +0000
Message-ID: <388272.patch.8d062afe73ba@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/8d062afe73bac28b9c2351a2b3cecb9fe71e7f25
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index 56408c1bfa6f..4e70dd5adf66 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -30,14 +30,13 @@ buildGoModule rec {
   preBuild = ''
     mkdir -p build/ui
     touch build/ui/index.html
-    export BUILD_DATE=$(date -u +%Y-%m-%dT%H:%M:%SZ)
     rm -rf hack/schema
   '';
 
   nativeCheckInputs = [ git ];
 
   checkPhase = ''
-    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v ^github.com/zarf-dev/zarf/src/internal/packager/images )
+    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v '^github.com/zarf-dev/zarf/src/internal/packager/images' )
   '';
 
   ldflags = [
@@ -68,7 +67,7 @@ buildGoModule rec {
     "-X"
     "k8s.io/component-base/version.gitCommit=46cec01b77565e9dd354e5965a0aa63e26b7bafe"
     "-X"
-    "k8s.io/component-base/version.buildDate=${buildDate}"
+    "k8s.io/component-base/version.buildDate=1970-01-01T00:00:00Z"
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
