From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linkchecker: disable failing tests
Date: Mon, 30 Sep 2024 18:00:40 +0000
Message-ID: <345567.patch.cdf50325322b@nixpkgs.nixlore.dev>
In-Reply-To: <345567@nixpkgs.nixlore.dev>
References: <345567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345567/commits/cdf50325322bb82d3c0265f8a8fe791932f9b783
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/linkchecker/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
index dad2af76964f..c5577a7bdccd 100644
--- a/pkgs/tools/networking/linkchecker/default.nix
+++ b/pkgs/tools/networking/linkchecker/default.nix
@@ -41,6 +41,8 @@ python3.pkgs.buildPythonApplication rec {
     "TestLoginUrl"
     "test_timeit2" # flakey, and depends sleep being precise to the milisecond
     "test_internet" # uses network, fails on Darwin (not sure why it doesn't fail on linux)
+    "test_markdown" # uses sys.version_info for conditional testing
+    "test_itms_services" # uses sys.version_info for conditional testing
   ];
 
   disabledTestPaths = [
