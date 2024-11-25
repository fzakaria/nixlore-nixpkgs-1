From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: remove references also in CA-derivations
Date: Mon, 25 Nov 2024 16:38:56 +0000
Message-ID: <354451.c2498510877@nixpkgs.nixlore.dev>
In-Reply-To: <354451@nixpkgs.nixlore.dev>
References: <354451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354451#issuecomment-2498510877
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Because with ca derivations enabled by default, there is this reference which isn't removed
>
> What leaves a reference to the bootstrap JDK? There shouldn’t be any present, so having to strip them out seems concerning.

The same thing that is required to have `disallowedReferences` here in the first place.
>
> > This is a bit above my knowledge. I did take a look there and am not that confident to change that. There seems to be only a few derivations which need that reference removed by hand (see the linked issue or #297466) and without this fix, `openjdk` will fail for everyone trying ca derivations for their config
>
> The current state is incorrect and does not prevent references to the correct bootstrap package on JDK 8. I only kept it when merging the packages into one file to avoid rebuilds. If we’re touching the disallowed references code, we should use `jdk-bootstrap'` consistently.

Ah, I missunderstood. I thought you were asking me to fix `disallowedReferences` in `stdenv.mkDerivation` (which would fix this and others like these, but is, like I said, above my understanding). If I now understand correctly, the following diff to this PR is what you are asking?:
```diff
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 3238dc521561..ff5371882d8e 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -580,8 +580,6 @@ stdenv.mkDerivation (finalAttrs: {
           mkdir -p $out/nix-support
           #TODO or printWords?  cf https://github.com/NixOS/nixpkgs/pull/27427#issuecomment-317293040
           echo -n "${setJavaClassPath}" > $out/nix-support/propagated-build-inputs
-          # remove references also in CA-derivations
-          find "$out" -type f -exec remove-references-to -t ${jdk-bootstrap'} '{}' +
         ''
       else
         ''
@@ -590,8 +588,6 @@ stdenv.mkDerivation (finalAttrs: {
           # properly.
           mkdir -p $jre/nix-support
           printWords ${setJavaClassPath} > $jre/nix-support/propagated-build-inputs
-          # remove references also in CA-derivations
-          find "$out" -type f -exec remove-references-to -t ${jdk-bootstrap} '{}' +
         ''
     )
     + ''
@@ -601,6 +597,8 @@ stdenv.mkDerivation (finalAttrs: {
       cat <<EOF > $out/nix-support/setup-hook
       if [ -z "\''${JAVA_HOME-}" ]; then export JAVA_HOME=$out/lib/openjdk; fi
       EOF
+      # remove references also in CA-derivations
+      find "$out" -type f -exec remove-references-to -t ${jdk-bootstrap'} '{}' +
     '';

   postFixup = ''
@@ -626,7 +624,7 @@ stdenv.mkDerivation (finalAttrs: {

   # TODO: The OpenJDK 8 derivation got this wrong.
   disallowedReferences = [
-    (if atLeast11 then jdk-bootstrap' else jdk-bootstrap)
+    jdk-bootstrap'
   ];

   passthru =
```
