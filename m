From: "hugolgst" <hugolgst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkl: init at 0.28.2
Date: Thu, 01 May 2025 11:12:30 +0000
Message-ID: <402086.rc2070161806@nixpkgs.nixlore.dev>
In-Reply-To: <402086.rc2063641762@nixpkgs.nixlore.dev>
References: <402086@nixpkgs.nixlore.dev> <402086.rc2063641762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402086#discussion_r2070161806
X-GitHub-Login: hugolgst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +    head -n2 ./pkl-cli/build/executable/jpkl | sed 's%java%${jdk}/bin/java%' > "$out/bin/pkl"
> +    tail -n+3 ./pkl-cli/build/executable/jpkl >> "$out/bin/pkl"
> +    chmod 755 "$out/bin/pkl"
> +
> +    runHook postInstall
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };

it build with this patch, would you know how I could make sure that the commit passed to the flag is actually the correct one? @dtomvan @FliegendeWurst 

```diff
diff --git a/pkgs/by-name/pk/pkl/package.nix b/pkgs/by-name/pk/pkl/package.nix
index 393026702fdf..3a33a3c4a5b4 100644
--- a/pkgs/by-name/pk/pkl/package.nix
+++ b/pkgs/by-name/pk/pkl/package.nix
@@ -12,7 +12,6 @@ let
   jdk = temurin-bin-21;
   gradleOverlay = gradle.override { java = jdk; };
   kotlinOverlay = kotlin.override { jre = jdk; };
-  commitHash = "8bd738e";
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "pkl";
@@ -22,7 +21,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple";
     repo = "pkl";
     tag = finalAttrs.version;
-    hash = "sha256-+ppGy3MSqxtecMXVhF13OY5VZ3F2C38AhBgUufiykOU=";
+    hash = "sha256-5MLSgG1JBxwMKvbp8lZytF7FdBPD0gQSJU+Woh+fCB8=";
+    leaveDotGit = true;
+    postFetch = ''
+      pushd $out
+      git rev-parse --short HEAD > .commit-hash
+      rm -rf .git
+      popd
+    '';
   };

   patches = [
@@ -49,11 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
     "spotlessCheck"
     "-DreleaseBuild=true"
     "-Dorg.gradle.java.home=${jdk}"
-    "-DcommitId=${commitHash}"
     "-Porg.gradle.java.installations.auto-download=false"
     "-Porg.gradle.java.installations.auto-detect=false"
   ];

+  gradleFlagsArray = [ "-DcommitId=$(cat .commit-hash)" ];
+
   JAVA_TOOL_OPTIONS = "-Dfile.encoding=utf-8";
   __darwinAllowLocalNetworking = true;
```
