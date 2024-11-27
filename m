From: "Vincent Bernat" <vincent@bernat.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnmic: fix version reporting
Date: Wed, 27 Nov 2024 19:33:54 +0000
Message-ID: <359655.patch.998c477262fb@nixpkgs.nixlore.dev>
In-Reply-To: <359655@nixpkgs.nixlore.dev>
References: <359655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359655/commits/998c477262fbb4a2d96a509a1df938a53c1fa0c1
X-GitHub-Login: vincentbernat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #359543
---
 pkgs/by-name/gn/gnmic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gn/gnmic/package.nix b/pkgs/by-name/gn/gnmic/package.nix
index 145f094aaaf8..e30006dcc4d5 100644
--- a/pkgs/by-name/gn/gnmic/package.nix
+++ b/pkgs/by-name/gn/gnmic/package.nix
@@ -21,9 +21,9 @@ buildGoModule rec {
 
   ldflags = [
     "-s" "-w"
-    "-X" "github.com/openconfig/gnmic/app.version=${version}"
-    "-X" "github.com/openconfig/gnmic/app.commit=${src.rev}"
-    "-X" "github.com/openconfig/gnmic/app.date=1970-01-01T00:00:00Z"
+    "-X" "github.com/openconfig/gnmic/pkg/app.version=${version}"
+    "-X" "github.com/openconfig/gnmic/pkg/app.commit=${src.rev}"
+    "-X" "github.com/openconfig/gnmic/pkg/app.date=1970-01-01T00:00:00Z"
   ];
   subPackages = [ "." ];
 
