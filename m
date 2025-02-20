From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] pre-commit: remove locale specification in preCheck
Date: Thu, 20 Feb 2025 22:07:16 +0000
Message-ID: <383766.patch.261633b66084@nixpkgs.nixlore.dev>
In-Reply-To: <383766@nixpkgs.nixlore.dev>
References: <383766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383766/commits/261633b66084ed69380b6511f311932a26caf4f5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPython* already provides global LANG specification.

Also remove glibcLocale from nativeCheckInputs,
without which the package still builds.
---
 pkgs/by-name/pr/pre-commit/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 9a8d5bd3a662..8c3b9aca06e6 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -7,7 +7,6 @@
   coursier,
   dotnet-sdk,
   gitMinimal,
-  glibcLocales,
   go,
   nodejs,
   perl,
@@ -52,7 +51,6 @@ buildPythonApplication rec {
     [
       cargo
       gitMinimal
-      glibcLocales
       go
       libiconv # For rust tests on Darwin
       perl
@@ -101,7 +99,7 @@ buildPythonApplication rec {
     + ''
       export GIT_AUTHOR_NAME=test GIT_COMMITTER_NAME=test \
              GIT_AUTHOR_EMAIL=test@example.com GIT_COMMITTER_EMAIL=test@example.com \
-             VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1 LANG=en_US.UTF-8
+             VIRTUALENV_NO_DOWNLOAD=1 PRE_COMMIT_NO_CONCURRENCY=1
     ''
     + lib.optionalString (!i686Linux) ''
       # Resolve `.NET location: Not found` errors for dotnet tests
