From: "Adam Dinwoodie" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fetchFromGitHub: refactor for scope clarity
Date: Thu, 16 Jan 2025 18:30:25 +0000
Message-ID: <374355.patch.c7b28585fb64@nixpkgs.nixlore.dev>
In-Reply-To: <374355@nixpkgs.nixlore.dev>
References: <374355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374355/commits/c7b28585fb64033dcb03e4991bd53c89d393fa75
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Philip Taron <philip.taron@gmail.com>
(cherry picked from commit 42574f52056f64257f964be558255e8f3271a03f)
---
 pkgs/build-support/fetchgithub/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
index 5a5fb81aeb32..12e49a5b5002 100644
--- a/pkgs/build-support/fetchgithub/default.nix
+++ b/pkgs/build-support/fetchgithub/default.nix
@@ -74,15 +74,16 @@ let
       # Use the archive URI for non-private repos, as the API endpoint has
       # relatively restrictive rate limits for unauthenticated users.
       url =
-        let
-          endpoint = "/repos/${owner}/${repo}/tarball/${revWithTag}";
-        in
-        if private
-        then
-          if githubBase == "github.com"
-          then "https://api.github.com${endpoint}"
-          else "https://${githubBase}/api/v3${endpoint}"
-        else "${baseUrl}/archive/${revWithTag}.tar.gz";
+        if private then
+          let
+            endpoint = "/repos/${owner}/${repo}/tarball/${revWithTag}";
+          in
+          if githubBase == "github.com" then
+            "https://api.github.com${endpoint}"
+          else
+            "https://${githubBase}/api/v3${endpoint}"
+        else
+          "${baseUrl}/archive/${revWithTag}.tar.gz";
       extension = "tar.gz";
 
       passthru = {
