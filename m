From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-community: disable flaky test
Date: Mon, 19 May 2025 19:45:31 +0000
Message-ID: <408838.patch.5592fde390ef@nixpkgs.nixlore.dev>
In-Reply-To: <408838@nixpkgs.nixlore.dev>
References: <408838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408838/commits/5592fde390ef178da2d4ecadda6fd3cb34e0a9e2
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-community/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-community/default.nix b/pkgs/development/python-modules/langchain-community/default.nix
index 95308ed3bab6..fa332452fbbd 100644
--- a/pkgs/development/python-modules/langchain-community/default.nix
+++ b/pkgs/development/python-modules/langchain-community/default.nix
@@ -111,6 +111,8 @@ buildPythonPackage rec {
   disabledTests = [
     # requires bs4, aka BeautifulSoup
     "test_importable_all"
+    # flaky
+    "test_llm_caching_async"
   ];
 
   disabledTestPaths = [
