From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] immich: init at 1.115.0; nixos/immich: init module
Date: Sun, 11 Aug 2024 15:14:53 +0000
Message-ID: <324127.rc1713006351@nixpkgs.nixlore.dev>
In-Reply-To: <324127.rc1712990698@nixpkgs.nixlore.dev>
References: <324127@nixpkgs.nixlore.dev> <324127.rc1712990698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324127#discussion_r1713006351
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
> @@ -0,0 +1,318 @@
> [...]
> +    inherit version;
> +    src = "${src}/machine-learning";
> +    pyproject = true;
> +
> +    postPatch = ''
> +      substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
> +
> +      # Allow immich to use pydantic v2

```diff
diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index bed875eadd35..fa8c34a1754b 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -53,6 +53,17 @@ let
     packages = [ ];
   };
 
+  python = python3.override {
+    packageOverrides = self: super: {
+      pydantic = self.pydantic_1;
+
+      versioningit = super.versioningit.overridePythonAttrs (old: rec {
+        # incompatible with pydantic_1
+        doCheck = false;
+      });
+    };
+  };
+
   # The geodata website is not versioned, so we use the internet archive
   geodata =
     runCommand "immich-geodata"
@@ -163,7 +174,7 @@ let
     '';
   };
 
-  machine-learning = python3.pkgs.buildPythonApplication {
+  machine-learning = python.pkgs.buildPythonApplication {
     pname = "immich-machine-learning";
     inherit version;
     src = "${src}/machine-learning";
@@ -171,13 +182,6 @@ let
 
     postPatch = ''
       substituteInPlace pyproject.toml --replace-fail 'fastapi-slim' 'fastapi'
-
-      # Allow immich to use pydantic v2
-      substituteInPlace app/schemas.py --replace-fail 'pydantic' 'pydantic.v1'
-      substituteInPlace app/main.py --replace-fail 'pydantic' 'pydantic.v1'
-      substituteInPlace app/config.py \
-        --replace-fail 'pydantic' 'pydantic.v1' \
-        --replace-fail '/cache' '/var/cache/immich'
     '';
 
     pythonRelaxDeps = [
@@ -186,13 +190,13 @@ let
     ];
     pythonRemoveDeps = [ "opencv-python-headless" ];
 
-    build-system = with python3.pkgs; [
+    build-system = with python.pkgs; [
       poetry-core
       cython
     ];
 
     dependencies =
-      with python3.pkgs;
+      with python.pkgs;
       [
         insightface
         opencv4
@@ -218,10 +222,10 @@ let
       mkdir -p $out/share
       cp log_conf.json $out/share
 
-      cp -r ann $out/${python3.sitePackages}/
+      cp -r ann $out/${python.sitePackages}/
 
-      makeWrapper ${lib.getExe python3.pkgs.gunicorn} $out/bin/machine-learning \
-        --prefix PYTHONPATH : "$out/${python3.sitePackages}:$PYTHONPATH" \
+      makeWrapper ${lib.getExe python.pkgs.gunicorn} $out/bin/machine-learning \
+        --prefix PYTHONPATH : "$out/${python.sitePackages}:$PYTHONPATH" \
         --set-default MACHINE_LEARNING_WORKERS 1 \
         --set-default MACHINE_LEARNING_WORKER_TIMEOUT 120 \
         --set-default IMMICH_HOST 127.0.0.1 \
@@ -268,7 +272,7 @@ buildNpmPackage' {
 
   nativeBuildInputs = [
     pkg-config
-    python3
+    python
     makeWrapper
     glib.dev
     nodePackages.node-gyp

```
