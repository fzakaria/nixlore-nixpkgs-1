From: "Brandt Keller" <brandt.keller@defenseunicorns.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] fix(zarf): update version - modify test command
Date: Sat, 08 Mar 2025 19:06:18 +0000
Message-ID: <388272.patch.271f6247f1e8@nixpkgs.nixlore.dev>
In-Reply-To: <388272@nixpkgs.nixlore.dev>
References: <388272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388272/commits/271f6247f1e85cdd8dcbf507b6e0160058136749
X-GitHub-Login: brandtkeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Brandt Keller <brandt.keller@defenseunicorns.com>
---
 pkgs/by-name/za/zarf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/za/zarf/package.nix b/pkgs/by-name/za/zarf/package.nix
index db35bc65e684..56408c1bfa6f 100644
--- a/pkgs/by-name/za/zarf/package.nix
+++ b/pkgs/by-name/za/zarf/package.nix
@@ -13,7 +13,7 @@ let
 in
 buildGoModule rec {
   pname = "zarf";
-  version = "0.49.1";
+  version = "0.50.0";
 
   src = fetchFromGitHub {
     owner = "zarf-dev";
@@ -34,10 +34,10 @@ buildGoModule rec {
     rm -rf hack/schema
   '';
 
-  doCheck = false;
+  nativeCheckInputs = [ git ];
 
   checkPhase = ''
-    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test')
+    go test -failfast $(go list ./... | grep -v '^github.com/zarf-dev/zarf/src/test' | grep -v ^github.com/zarf-dev/zarf/src/internal/packager/images )
   '';
 
   ldflags = [
