From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: jetbrains.jdk
Date: Tue, 15 Jul 2025 14:13:40 +0000
Message-ID: <425328.c3073783807@nixpkgs.nixlore.dev>
In-Reply-To: <425328@nixpkgs.nixlore.dev>
References: <425328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425328#issuecomment-3073783807
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have managed to get it building using this ugly hack with help of LLMs. There must be something wrong with passing the variables down.
```patch
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix	(revision dbf31c57edaa762e4461cb3ae68ad84a98af9b12)
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix	(date 1752584988696)
@@ -76,14 +76,15 @@
         -e "s/SOURCE_DATE_EPOCH=.*//" \
         -e "s/export SOURCE_DATE_EPOCH//" \
         -i jb/project/tools/common/scripts/common.sh
-    configureFlags=$(echo $configureFlags | sed 's/--host=[^ ]*//')
-    sed -i "s|STATIC_CONF_ARGS|STATIC_CONF_ARGS \$configureFlags|" jb/project/tools/linux/scripts/mkimages_${arch}.sh
+    configureFlags=$(echo "${configureFlags:-}" | sed 's/--host=[^ ]*//')
+    sed -i "s|STATIC_CONF_ARGS|STATIC_CONF_ARGS $configureFlags|" jb/project/tools/linux/scripts/mkimages_${arch}.sh
     sed \
         -e "s/create_image_bundle \"jb/#/" \
         -e "s/echo Creating /exit 0 #/" \
         -i jb/project/tools/linux/scripts/mkimages_${arch}.sh
 
     patchShebangs .
+    export BOOT_JDK
     ./jb/project/tools/linux/scripts/mkimages_${arch}.sh ${build} ${
       if debugBuild then "fd" else (if withJcef then "jcef" else "nomod")
     }
```
