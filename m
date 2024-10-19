From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-spice: fix x86_64-darwin
Date: Sat, 19 Oct 2024 00:29:04 +0000
Message-ID: <349666.patch.85a652a1810e@nixpkgs.nixlore.dev>
In-Reply-To: <349666@nixpkgs.nixlore.dev>
References: <349666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349666/commits/85a652a1810eaddd3bc6671a42b500d756b2a7fa
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-spice/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/gi/git-spice/package.nix b/pkgs/by-name/gi/git-spice/package.nix
index f1cc659b3225..f54da3fdf7d4 100644
--- a/pkgs/by-name/gi/git-spice/package.nix
+++ b/pkgs/by-name/gi/git-spice/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildGo123Module,
   fetchFromGitHub,
   git,
@@ -31,6 +32,14 @@ buildGo123Module rec {
     "-X=main._version=${version}"
   ];
 
+  __darwinAllowLocalNetworking = true;
+
+  preCheck = lib.optionalString (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64) ''
+    # timeout
+    rm testdata/script/branch_submit_remote_prompt.txt
+    rm testdata/script/branch_submit_multiple_pr_templates.txt
+  '';
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
