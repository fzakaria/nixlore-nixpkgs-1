From: "Benjamin Kitt" <benjamin.kitt@lob.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] claude-squad: address reviewer feedback
Date: Thu, 10 Jul 2025 21:21:04 +0000
Message-ID: <424155.patch.22b8e448e0f1@nixpkgs.nixlore.dev>
In-Reply-To: <424155@nixpkgs.nixlore.dev>
References: <424155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424155/commits/22b8e448e0f149371de2ade56ba70b7535182960
X-GitHub-Login: benjaminkitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use fixed-point lambdas instead of rec
- Use tag instead of rev for fetching tags
- Remove with lib from meta scope
- Add maintainer (benjaminkitt)
- Expand platform support to include Darwin
- Format with nixfmt

🤖 Generated with [Claude Code](https://claude.ai/code)

Co-Authored-By: Claude <noreply@anthropic.com>
---
 maintainers/maintainer-list.nix          |  5 +++++
 pkgs/by-name/cl/claude-squad/package.nix | 16 ++++++++--------
 2 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3259e4ac12b0..43e14ec17cfc 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3113,6 +3113,11 @@
     githubId = 7118777;
     keys = [ { fingerprint = "E9A3 7864 2165 28CE 507C  CA82 72EA BF75 C331 CD25"; } ];
   };
+  benjaminkitt = {
+    name = "Benjamin Kitt";
+    github = "benjaminkitt";
+    githubId = 113823136;
+  };
   benkuhn = {
     email = "ben@ben-kuhn.com";
     github = "ben-kuhn";
diff --git a/pkgs/by-name/cl/claude-squad/package.nix b/pkgs/by-name/cl/claude-squad/package.nix
index fb4b57170cab..93bae13526c3 100644
--- a/pkgs/by-name/cl/claude-squad/package.nix
+++ b/pkgs/by-name/cl/claude-squad/package.nix
@@ -6,14 +6,14 @@
   gh,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "claude-squad";
   version = "1.0.8";
 
   src = fetchFromGitHub {
     owner = "smtg-ai";
     repo = "claude-squad";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-mzW9Z+QN4EQ3JLFD3uTDT2/c+ZGLzMqngl3o5TVBZN0=";
   };
 
@@ -22,7 +22,7 @@ buildGoModule rec {
   ldflags = [
     "-s"
     "-w"
-    "-X main.version=${version}"
+    "-X main.version=${finalAttrs.version}"
   ];
 
   nativeBuildInputs = [
@@ -34,12 +34,12 @@ buildGoModule rec {
     mv $out/bin/claude-squad $out/bin/cs
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Terminal application for managing multiple AI coding agents in isolated workspaces";
     homepage = "https://github.com/smtg-ai/claude-squad";
-    license = licenses.agpl3Only;
-    maintainers = with maintainers; [ ];
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ benjaminkitt ];
     mainProgram = "cs";
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.darwin;
   };
-}
\ No newline at end of file
+})
