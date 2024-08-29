From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chatblade: 0.6.2 -> 0.6.3
Date: Thu, 29 Aug 2024 11:35:05 +0000
Message-ID: <338163.patch.ed343166a32f@nixpkgs.nixlore.dev>
In-Reply-To: <338163@nixpkgs.nixlore.dev>
References: <338163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338163/commits/ed343166a32f4bd3428c56da78f638e7f4c49c8f
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/chatblade/default.nix | 21 ++------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/pkgs/applications/misc/chatblade/default.nix b/pkgs/applications/misc/chatblade/default.nix
index 5105abd271c6..8ffb326572ef 100644
--- a/pkgs/applications/misc/chatblade/default.nix
+++ b/pkgs/applications/misc/chatblade/default.nix
@@ -2,41 +2,24 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "chatblade";
-  version = "0.6.2";
+  version = "0.6.3";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-N4YzXOlD1ULhiHrqA6CLOwBStQSEbz8yqtOt5mCRWLQ=";
+    hash = "sha256-4zLyIrBkilZ2ciBRkU41iK6Q8xDTdFJYOYalNeEMApg=";
   };
 
   doCheck = false; # there are no tests
 
   pythonImportsCheck = [ "chatblade" ];
   propagatedBuildInputs = with python3Packages; [
-    aiohttp
-    aiosignal
-    async-timeout
-    attrs
-    certifi
-    charset-normalizer
-    frozenlist
-    idna
-    markdown-it-py
-    mdurl
-    multidict
     openai
     platformdirs
-    pygments
     pylatexenc
     pyyaml
-    regex
-    requests
     rich
     tiktoken
-    tqdm
-    urllib3
-    yarl
   ];
 
   meta = with lib; {
