From: "Elliot Cameron" <nixpkgs-commits@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noseyparker: 0.12.0 -> 0.18.1
Date: Wed, 24 Jul 2024 19:01:45 +0000
Message-ID: <329719.patch.a0e4fc38b60a@nixpkgs.nixlore.dev>
In-Reply-To: <329719@nixpkgs.nixlore.dev>
References: <329719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329719/commits/a0e4fc38b60a7b41045a4e6eb42920d7e23caaf5
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/noseyparker/default.nix | 34 ++++++++++++++-------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/tools/security/noseyparker/default.nix b/pkgs/tools/security/noseyparker/default.nix
index 72a1d87f1112..b39666071fb6 100644
--- a/pkgs/tools/security/noseyparker/default.nix
+++ b/pkgs/tools/security/noseyparker/default.nix
@@ -1,38 +1,50 @@
 { lib
 , rustPlatform
 , fetchFromGitHub
+, boost
 , cmake
-, pkg-config
-, openssl
+, git
 , hyperscan
+, openssl
+, pkg-config
 }:
 
 rustPlatform.buildRustPackage rec {
   pname = "noseyparker";
-  version = "0.12.0";
+  version = "0.18.1";
 
   src = fetchFromGitHub {
     owner = "praetorian-inc";
     repo = "noseyparker";
     rev = "v${version}";
-    hash = "sha256-qop6KjTFPQ5o1kPEVPP0AfDfr8w/JP3YmC+sb5OUbDY=";
+    hash = "sha256-IorJWXhS1ZUye1wKPnGb+zx/YgfXhwi3cb/V3zpYaKY=";
   };
 
-  cargoHash = "sha256-ZtoJO/R11qTFYAE6G7AVCpnYZ3JGrxtVSXvCm0W8DAA=";
+  cargoHash = "sha256-xf70RKPZY96oUuifBC0mg5lV0MjGpzR2qDQbNJMSYtM=";
 
-  postPatch = ''
-    # disabledTests (network, failing)
-    rm tests/test_noseyparker_github.rs
-    rm tests/test_noseyparker_scan.rs
-  '';
+  nativeCheckInputs = [
+    git
+  ];
+
+  checkFlags = [
+    # These tests expect access to network to clone and use GitHub API
+    "--skip=github::github_repos_list_multiple_user_dedupe_jsonl_format"
+    "--skip=github::github_repos_list_org_badtoken"
+    "--skip=github::github_repos_list_user_badtoken"
+    "--skip=github::github_repos_list_user_human_format"
+    "--skip=github::github_repos_list_user_json_format"
+    "--skip=github::github_repos_list_user_jsonl_format"
+    "--skip=scan::appmaker::scan_workflow_from_git_url"
+  ];
 
   nativeBuildInputs = [
     cmake
     pkg-config
   ];
   buildInputs = [
-    openssl
+    boost
     hyperscan
+    openssl
   ];
 
   OPENSSL_NO_VENDOR = 1;
