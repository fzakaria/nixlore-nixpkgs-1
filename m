From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] noseyparker: skip a flaky test
Date: Thu, 03 Jul 2025 08:34:53 +0000
Message-ID: <422012.patch.584a674ef4f1@nixpkgs.nixlore.dev>
In-Reply-To: <422012@nixpkgs.nixlore.dev>
References: <422012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422012/commits/584a674ef4f16857349e1c333dc535bea69f6486
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noseyparker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/no/noseyparker/package.nix b/pkgs/by-name/no/noseyparker/package.nix
index c5791af82ea1..2fa88343145a 100644
--- a/pkgs/by-name/no/noseyparker/package.nix
+++ b/pkgs/by-name/no/noseyparker/package.nix
@@ -41,6 +41,9 @@ rustPlatform.buildRustPackage rec {
     "--skip=github::github_repos_list_user_jsonl_format"
     "--skip=github::github_repos_list_user_repo_filter"
     "--skip=scan::appmaker::scan_workflow_from_git_url"
+
+    # This caused a flaky result. See https://github.com/NixOS/nixpkgs/pull/422012#issuecomment-3031728181
+    "--skip=scan::git_url::git_binary_missing"
   ];
 
   nativeBuildInputs = [
