From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] noseyparker: skip external Git-dependent tests to prevent instability
Date: Thu, 03 Jul 2025 08:34:54 +0000
Message-ID: <422012.patch.168457230fdc@nixpkgs.nixlore.dev>
In-Reply-To: <422012@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012/commits/168457230fdc9c7c11ccf7e774c62d8b95ac183d
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noseyparker/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
index 2fa88343145a..e830e452b015 100644
--- a/pkgs/by-name/no/noseyparker/package.nix
+++ b/pkgs/by-name/no/noseyparker/package.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
   boost,
   cmake,
-  git,
   vectorscan,
   openssl,
   pkg-config,
@@ -27,10 +26,6 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-hVBHIm/12WU6g45QMxxuGk41B0kwThk7A84fOxArvno=";
 
-  nativeCheckInputs = [
-    git
-  ];
-
   checkFlags = [
     # These tests expect access to network to clone and use GitHub API
     "--skip=github::github_repos_list_multiple_user_dedupe_jsonl_format"
@@ -44,6 +39,11 @@ rustPlatform.buildRustPackage rec {
 
     # This caused a flaky result. See https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031728181
     "--skip=scan::git_url::git_binary_missing"
+
+    # Also skips all tests which depend on external git command to prevent unstable tests similar to git_binary_missing
+    # See https://github.com/NixOS/nixpkgs/pull/422012#discussion_r2182551619
+    "--skip=scan::git_url::https_nonexistent"
+    "--skip=scan::basic::scan_git_emptyrepo"
   ];
 
   nativeBuildInputs = [
