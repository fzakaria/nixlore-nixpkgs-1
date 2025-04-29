From: "Edwin Hermans" <edwin@madtech.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Possible fix for commit hash
Date: Tue, 29 Apr 2025 15:53:31 +0000
Message-ID: <402853.patch.a67742ffb565@nixpkgs.nixlore.dev>
In-Reply-To: <402853@nixpkgs.nixlore.dev>
References: <402853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402853/commits/a67742ffb5655a00b7fe19fb062df81e1920156b
X-GitHub-Login: madeddie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about this @Aleksanaa ?
---
 pkgs/by-name/op/openhue-cli/package.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/openhue-cli/package.nix b/pkgs/by-name/op/openhue-cli/package.nix
index f7e990c8e0c8..ba9460010bfe 100644
--- a/pkgs/by-name/op/openhue-cli/package.nix
+++ b/pkgs/by-name/op/openhue-cli/package.nix
@@ -14,22 +14,29 @@ buildGoModule (finalAttrs: {
     owner = "openhue";
     repo = "openhue-cli";
     tag = finalAttrs.version;
-    hash = "sha256-yIPqjKIvYk2Y9BYieqrm5QvvAHnuImXEDbI1JOy0kBA=";
+    hash = "sha256-LSaHE3gdjpNea6o+D/JGvHtwvG13LbHv2pDcZhlIoEE=";
+    leaveDotGit = true;
+    postFetch = ''
+      cd "$out"
+      git rev-parse HEAD > $out/COMMIT
+      find "$out" -name .git -print0 | xargs -0 rm -rf
+    '';
   };
 
   vendorHash = "sha256-lqIzmtFtkfrJSrpic79Is0yGpnLUysPQLn2lp/Mh+u4=";
 
   env.CGO_ENABLED = 0;
 
-  rev = "c37f2a910173d8c9df42b40bd6efb583307a40cc";
-
   ldflags = [
     "-s"
     "-w"
     "-X main.version=${finalAttrs.version}"
-    "-X main.commit=${finalAttrs.rev}"
   ];
 
+  preBuild = ''
+    ldflags+=" -X main.commit=$(cat COMMIT)"
+  '';
+
   postInstall = ''
     mv $out/bin/openhue-cli $out/bin/openhue
   '';
