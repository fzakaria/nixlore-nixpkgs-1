From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] chickenPackages.chickenEggs: adapt update script
Date: Sun, 19 Jan 2025 20:50:33 +0000
Message-ID: <375152.patch.6c6784a197eb@nixpkgs.nixlore.dev>
In-Reply-To: <375152@nixpkgs.nixlore.dev>
References: <375152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375152/commits/6c6784a197ebae4cdf9fc9e7f7139a21dd129b7e
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/5/update.sh | 15 ++++++---------
 1 file changed, 6 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/update.sh b/pkgs/development/compilers/chicken/5/update.sh
index 59f5337dbb6d..2dcceef456dd 100755
--- a/pkgs/development/compilers/chicken/5/update.sh
+++ b/pkgs/development/compilers/chicken/5/update.sh
@@ -1,19 +1,16 @@
 #!/usr/bin/env nix-shell
-#! nix-shell -I nixpkgs=../../../../.. -i oil -p oil chicken
+#! nix-shell -I nixpkgs=../../../../.. -i ysh -p oils-for-unix chicken
 
-export URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
+setglobal ENV.URL_PREFIX="https://code.call-cc.org/egg-tarballs/5/"
 cd $(nix-prefetch-url \
      'https://code.call-cc.org/cgi-bin/gitweb.cgi?p=eggs-5-latest.git;a=snapshot;h=master;sf=tgz' \
      --name chicken-eggs-5-latest --unpack --print-path | tail -1)
 
 echo "# THIS IS A GENERATED FILE.  DO NOT EDIT!" > $_this_dir/deps.toml
 for i, item in */*/*.egg {
-  var EGG_NAME=$(dirname $(dirname $item))
-  var EGG_VERSION=$(basename $(dirname $item))
-  var EGG_URL="${URL_PREFIX}${EGG_NAME}/${EGG_NAME}-${EGG_VERSION}.tar.gz"
-  var EGG_SHA256=$(nix-prefetch-url $EGG_URL)
-  export EGG_NAME
-  export EGG_VERSION
-  export EGG_SHA256
+  setglobal ENV.EGG_NAME=$(dirname $(dirname $item))
+  setglobal ENV.EGG_VERSION=$(basename $(dirname $item))
+  setglobal ENV.EGG_URL="$[ENV.URL_PREFIX]$[ENV.EGG_NAME]/$[ENV.EGG_NAME]-$[ENV.EGG_VERSION].tar.gz"
+  setglobal ENV.EGG_SHA256=$(nix-prefetch-url $[ENV.EGG_URL])
   csi -s $_this_dir/read-egg.scm < $item
 } >> $_this_dir/deps.toml
