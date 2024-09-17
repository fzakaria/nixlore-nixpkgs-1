From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] overcommit: add passthru.tests.version, meta.mainProgram
Date: Tue, 17 Sep 2024 18:50:22 +0000
Message-ID: <342605.patch.bbef1be3121a@nixpkgs.nixlore.dev>
In-Reply-To: <342605@nixpkgs.nixlore.dev>
References: <342605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342605/commits/bbef1be3121a0a1a49405644c2af1bc55c48f2db
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/overcommit/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/ov/overcommit/package.nix b/pkgs/by-name/ov/overcommit/package.nix
index 707d194c5896..8100ba20db42 100644
--- a/pkgs/by-name/ov/overcommit/package.nix
+++ b/pkgs/by-name/ov/overcommit/package.nix
@@ -4,6 +4,8 @@
   bundlerUpdateScript,
   git,
   makeWrapper,
+  overcommit,
+  testers,
 }:
 
 bundlerApp {
@@ -18,13 +20,19 @@ bundlerApp {
   '';
 
   passthru = {
+    tests.version = testers.testVersion {
+      package = overcommit;
+      version = (import ./gemset.nix).overcommit.version;
+    };
     updateScript = bundlerUpdateScript "overcommit";
   };
 
   meta = with lib; {
     description = "Tool to manage and configure Git hooks";
     homepage = "https://github.com/sds/overcommit";
+    changelog = "https://github.com/sds/overcommit/blob/main/CHANGELOG.md";
     license = licenses.mit;
+    mainProgram = "overcommit";
     maintainers = with maintainers; [
       Br1ght0ne
       anthonyroussel
