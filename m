From: "Simon Schoeters" <b2282e9d-46e8-4ec4-946a-b6ad84078b1c@astil.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] move commit to variable
Date: Wed, 20 Mar 2024 15:41:18 +0000
Message-ID: <297480.patch.f4f5a30a080f@nixpkgs.nixlore.dev>
In-Reply-To: <297480@nixpkgs.nixlore.dev>
References: <297480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297480/commits/f4f5a30a080f286ac8877112169a895f4b69fb41
X-GitHub-Login: cimm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/payme/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pa/payme/package.nix b/pkgs/by-name/pa/payme/package.nix
index 76cf19bcbd7a..89e79f6847db 100644
--- a/pkgs/by-name/pa/payme/package.nix
+++ b/pkgs/by-name/pa/payme/package.nix
@@ -3,6 +3,7 @@
 buildGoModule rec {
   pname = "payme";
   version = "1.2.0";
+  commit = "416d53e3f518898a0411889a5af08e8d9858e70e";
 
   src = fetchFromGitHub {
     owner = "jovandeginste";
@@ -16,8 +17,8 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.gitRefName=v${version}"
-    "-X main.gitCommit=416d53e3f518898a0411889a5af08e8d9858e70e"
+    "-X main.gitRefName=${src.rev}"
+    "-X main.gitCommit=${commit}"
   ];
 
   meta = {
