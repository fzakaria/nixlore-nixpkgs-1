From: "Marcus Ramberg" <marcus@means.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] google-cloud-sdk: update update.sh to generate nixfmt valid data.nix
Date: Sun, 19 Jan 2025 20:01:12 +0000
Message-ID: <375140.patch.610753a12377@nixpkgs.nixlore.dev>
In-Reply-To: <375140@nixpkgs.nixlore.dev>
References: <375140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375140/commits/610753a12377a2c4b9f3793b69b77e7f136ed194
X-GitHub-Login: marcusramberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/data.nix  | 45 +++++++++------------
 pkgs/tools/admin/google-cloud-sdk/update.sh | 18 ++++-----
 2 files changed, 29 insertions(+), 34 deletions(-)

diff --git a/pkgs/tools/admin/google-cloud-sdk/data.nix b/pkgs/tools/admin/google-cloud-sdk/data.nix
index 709a9a6d8353..6f9630baec84 100644
--- a/pkgs/tools/admin/google-cloud-sdk/data.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/data.nix
@@ -3,30 +3,25 @@
 {
   version = "506.0.0";
   googleCloudSdkPkgs = {
-    x86_64-linux =
-      {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86_64.tar.gz";
-        sha256 = "0mc8mbqgg3mrid7xvyhhlcmwpi35d887fad3avbbffd4xf9l6spz";
-      };
-    x86_64-darwin =
-      {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-x86_64.tar.gz";
-        sha256 = "1mvhynl775jv1x59b60ka1bz8jnb3cr96mck678xc03wr8vqb1ds";
-      };
-    aarch64-linux =
-      {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-arm.tar.gz";
-        sha256 = "16yg58ijb89hfn5sg7bdayh3dj9xcvv318r9bil3qy2g1h3m8373";
-      };
-    aarch64-darwin =
-      {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-arm.tar.gz";
-        sha256 = "0hpv0z4hg1rbgac8vpayxfgl2xxlp63yyk78b6qjfnwcnpv0v98m";
-      };
-    i686-linux =
-      {
-        url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86.tar.gz";
-        sha256 = "1bbjvcg2smnh19985g9zc8cjgm6dnkpg5wvnspz7hvjdr1c5qqc8";
-      };
+    x86_64-linux = {
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86_64.tar.gz";
+      sha256 = "0mc8mbqgg3mrid7xvyhhlcmwpi35d887fad3avbbffd4xf9l6spz";
+    };
+    x86_64-darwin = {
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-x86_64.tar.gz";
+      sha256 = "1mvhynl775jv1x59b60ka1bz8jnb3cr96mck678xc03wr8vqb1ds";
+    };
+    aarch64-linux = {
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-arm.tar.gz";
+      sha256 = "16yg58ijb89hfn5sg7bdayh3dj9xcvv318r9bil3qy2g1h3m8373";
+    };
+    aarch64-darwin = {
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-darwin-arm.tar.gz";
+      sha256 = "0hpv0z4hg1rbgac8vpayxfgl2xxlp63yyk78b6qjfnwcnpv0v98m";
+    };
+    i686-linux = {
+      url = "https://dl.google.com/dl/cloudsdk/channels/rapid/downloads/google-cloud-sdk-506.0.0-linux-x86.tar.gz";
+      sha256 = "1bbjvcg2smnh19985g9zc8cjgm6dnkpg5wvnspz7hvjdr1c5qqc8";
+    };
   };
 }
diff --git a/pkgs/tools/admin/google-cloud-sdk/update.sh b/pkgs/tools/admin/google-cloud-sdk/update.sh
index 5b400dba3348..e80974d3bf4a 100755
--- a/pkgs/tools/admin/google-cloud-sdk/update.sh
+++ b/pkgs/tools/admin/google-cloud-sdk/update.sh
@@ -12,10 +12,10 @@ function genMainSrc() {
     local url="${BASE_URL}-${VERSION}-${1}-${2}.tar.gz"
     local sha256
     sha256=$(nix-prefetch-url "$url")
-    echo "      {"
-    echo "        url = \"${url}\";"
-    echo "        sha256 = \"${sha256}\";"
-    echo "      };"
+    echo " {"
+    echo "      url = \"${url}\";"
+    echo "      sha256 = \"${sha256}\";"
+    echo "    };"
 }
 
 {
@@ -27,19 +27,19 @@ function genMainSrc() {
   googleCloudSdkPkgs = {
 EOF
 
-    echo "    x86_64-linux ="
+    echo -n "    x86_64-linux ="
     genMainSrc "linux" "x86_64"
 
-    echo "    x86_64-darwin ="
+    echo -n "    x86_64-darwin ="
     genMainSrc "darwin" "x86_64"
 
-    echo "    aarch64-linux ="
+    echo -n "    aarch64-linux ="
     genMainSrc "linux" "arm"
 
-    echo "    aarch64-darwin ="
+    echo -n "    aarch64-darwin ="
     genMainSrc "darwin" "arm"
 
-    echo "    i686-linux ="
+    echo -n "    i686-linux ="
     genMainSrc "linux" "x86"
 
     echo "  };"
