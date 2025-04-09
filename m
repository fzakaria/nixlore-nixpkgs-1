From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nrfutil: 7.13.0 -> 8.0.0
Date: Wed, 09 Apr 2025 05:45:04 +0000
Message-ID: <397288.patch.095860bbf4d0@nixpkgs.nixlore.dev>
In-Reply-To: <397288@nixpkgs.nixlore.dev>
References: <397288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397288/commits/095860bbf4d0caea03d9254b85ef1cb3dde95596
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nr/nrfutil/source.nix | 12 ++++++++----
 pkgs/by-name/nr/nrfutil/update.sh  |  1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nr/nrfutil/source.nix b/pkgs/by-name/nr/nrfutil/source.nix
index 6d48b7274120..fa0226a6d079 100644
--- a/pkgs/by-name/nr/nrfutil/source.nix
+++ b/pkgs/by-name/nr/nrfutil/source.nix
@@ -1,15 +1,19 @@
 {
-  version = "7.13.0";
+  version = "8.0.0";
+  aarch64-linux = {
+    name = "aarch64-unknown-linux-gnu";
+    hash = "sha256-53OGl8TbEw0RiocCQ5HtKmrETnRf3P8ePYC5hKyGyuM=";
+  };
   x86_64-linux = {
     name = "x86_64-unknown-linux-gnu";
-    hash = "sha256-R3OF/340xEab+0zamfwvejY16fjy/3TrzMvQaBlVxHw=";
+    hash = "sha256-WlGxUln8S/hPDsTGVGa8qTiWcfEaw9bL3CuKqFnWCnA=";
   };
   x86_64-darwin = {
     name = "x86_64-apple-darwin";
-    hash = "sha256-cnZkVkTbQ/+ciITPEx2vxxZchCC54T0JOApB4HKp8e0=";
+    hash = "sha256-gfz4S/WKlRGiTQcbqfnDPLQx8dRqPgK2GKVmrwDRrJU=";
   };
   aarch64-darwin = {
     name = "aarch64-apple-darwin";
-    hash = "sha256-5VxDQ25tW+qTXHwkltpaAm4AnQvA18qGMaflYQzE2pQ=";
+    hash = "sha256-YI+qiiwLJ280ij1HTPS3B3fKRnn28Z+yN+PZxGjhf9s=";
   };
 }
diff --git a/pkgs/by-name/nr/nrfutil/update.sh b/pkgs/by-name/nr/nrfutil/update.sh
index a7efb9d49aae..b24297ee2e97 100755
--- a/pkgs/by-name/nr/nrfutil/update.sh
+++ b/pkgs/by-name/nr/nrfutil/update.sh
@@ -14,6 +14,7 @@ declare -A versions
 declare -A hashes
 
 architectures["x86_64-linux"]="x86_64-unknown-linux-gnu"
+architectures["aarch64-linux"]="aarch64-unknown-linux-gnu"
 architectures["x86_64-darwin"]="x86_64-apple-darwin"
 architectures["aarch64-darwin"]="aarch64-apple-darwin"
 
