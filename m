From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] hcp: add version test
Date: Tue, 04 Feb 2025 01:22:00 +0000
Message-ID: <379223.patch.e48cb04410f1@nixpkgs.nixlore.dev>
In-Reply-To: <379223@nixpkgs.nixlore.dev>
References: <379223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379223/commits/e48cb04410f1f1a1b2f33289f29e1a0490963f65
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hc/hcp/package.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hc/hcp/package.nix b/pkgs/by-name/hc/hcp/package.nix
index e4752fc202f2..af2b37fcde30 100644
--- a/pkgs/by-name/hc/hcp/package.nix
+++ b/pkgs/by-name/hc/hcp/package.nix
@@ -3,8 +3,10 @@
   buildGoModule,
   fetchFromGitHub,
   getent,
+  hcp,
   makeBinaryWrapper,
   nix-update-script,
+  testers,
   xdg-utils,
 }:
 
@@ -38,7 +40,14 @@ buildGoModule rec {
       }
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    tests.version = testers.testVersion {
+      package = hcp;
+      command = "HOME=$TMPDIR hcp version";
+      version = src.tag;
+    };
+    updateScript = nix-update-script { };
+  };
 
   meta = {
     description = "HashiCorp Cloud Platform CLI";
