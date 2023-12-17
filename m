From: "nicolas-goudry" <nicolas-goudry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: devendor bundled git
Date: Sun, 17 Dec 2023 10:03:36 +0000
Message-ID: <273098.rc1429111435@nixpkgs.nixlore.dev>
In-Reply-To: <273098.rc1422281274@nixpkgs.nixlore.dev>
References: <273098@nixpkgs.nixlore.dev> <273098.rc1422281274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273098#discussion_r1429111435
X-GitHub-Login: nicolas-goudry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -127,10 +127,20 @@ let
> [...]
> +      mv nodegit-ubuntu-18.node nodegit-ubuntu-18-ssl-1.1.1.node
> +      mv nodegit-ubuntu-18-ssl-static.node nodegit-ubuntu-18.node
> +      chmod 755 nodegit-ubuntu-18.node
> +      popd
> +
> +      rm -rf $out/share/${pname}/resources/app.asar.unpacked/git
> +      ln -s ${git} $out/share/${pname}/resources/app.asar.unpacked/git
> +      makeWrapper $out/share/${pname}/${pname} $out/bin/${pname} --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"

The current patch I have is the following:

```diff
--- a/pkgs/applications/version-management/gitkraken/default.nix
+++ b/pkgs/applications/version-management/gitkraken/default.nix
@@ -97,9 +97,9 @@ let
     ];
 
     desktopItems = [ (makeDesktopItem {
-      name = pname;
-      exec = pname;
-      icon = pname;
+      name = "GitKraken";
+      exec = "gitkraken";
+      icon = "gitkraken";
       desktopName = "GitKraken";
       genericName = "Git Client";
       categories = [ "Development" ];
@@ -112,35 +112,35 @@ let
     installPhase = ''
       runHook preInstall
 
-      mkdir -p $out/share/${pname}/
-      cp -R $src/* $out/share/${pname}
+      mkdir -p $out/share/gitkraken/
+      cp -R $src/* $out/share/gitkraken
 
       mkdir -p $out/share/pixmaps
-      cp ${pname}.png $out/share/pixmaps/${pname}.png
+      cp gitkraken.png $out/share/pixmaps/gitkraken.png
 
       runHook postInstall
     '';
 
     postFixup = ''
-      pushd $out/share/${pname}
-      for file in ${pname} chrome-sandbox chrome_crashpad_handler; do
+      pushd $out/share/gitkraken
+      for file in gitkraken chrome-sandbox chrome_crashpad_handler; do
         patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" $file
       done
 
-      for file in $(find . -type f \( -name \*.node -o -name ${pname} -o -name git -o -name git-\* -o -name scalar -o -name \*.so\* \) ); do
-        patchelf --set-rpath ${libPath}:$out/share/${pname} $file || true
+      for file in $(find . -type f \( -name \*.node -o -name gitkraken -o -name git -o -name git-\* -o -name scalar -o -name \*.so\* \) ); do
+        patchelf --set-rpath ${libPath}:$out/share/gitkraken $file || true
       done
       popd
 
-      pushd $out/share/${pname}/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
+      pushd $out/share/gitkraken/resources/app.asar.unpacked/node_modules/@axosoft/nodegit/build/Release
       mv nodegit-ubuntu-18.node nodegit-ubuntu-18-ssl-1.1.1.node
       mv nodegit-ubuntu-18-ssl-static.node nodegit-ubuntu-18.node
       chmod 755 nodegit-ubuntu-18.node
       popd
 
-      rm -rf $out/share/${pname}/resources/app.asar.unpacked/git
-      ln -s ${git} $out/share/${pname}/resources/app.asar.unpacked/git
-      makeWrapper $out/share/${pname}/${pname} $out/bin/${pname} --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"
+      rm -rf $out/share/gitkraken/resources/app.asar.unpacked/git
+      ln -s ${git} $out/share/gitkraken/resources/app.asar.unpacked/git
+      makeWrapper $out/share/gitkraken/gitkraken $out/bin/gitkraken --set GIT_SSL_CAINFO "${cacert}/etc/ssl/certs/ca-bundle.crt"
     '';
   };
```

I’m wondering if I should keep the `$out/share/${pname}`.
