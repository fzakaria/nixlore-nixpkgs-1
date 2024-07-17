From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildImage Cannot Append to Environment Variables
Date: Wed, 17 Jul 2024 16:53:50 +0000
Message-ID: <277750.c2233763209@nixpkgs.nixlore.dev>
In-Reply-To: <277750@nixpkgs.nixlore.dev>
References: <277750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277750#issuecomment-2233763209
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mcmah309 I think something like this may be the best shot:
```diff
diff --git a/flake.nix b/flake.nix
index 7f0e0b3..3160b5a 100644
--- a/flake.nix
+++ b/flake.nix
@@ -22,6 +22,13 @@
           ];
         };
       };
+      getEnvFromImage = image: var: builtins.readFile (pkgs.runCommand "get-env" {
+        buildInputs = [ pkgs.jq ];
+      } ''
+        config=$(tar xzf ${image} manifest.json -O | jq -r '.[0].Config')
+        tar xzf ${image} "$config" -O | jq -r '.config.Env[] | select(startswith("${var}=")) | sub("^${var}="; "")' > $out
+      '');
+      oldPath = getEnvFromImage ensurePathExists "PATH";
     in {
       envTest = pkgs.dockerTools.buildImage {
         name = "env-test";
@@ -29,7 +36,7 @@
         config = {
           Env = [
             "FLUTTER_HOME=${FLUTTER_HOME}" # Works
-            "PATH=/bin:\${PATH}:${FLUTTER_HOME}/bin:${FLUTTER_HOME}/bin/cache/dart-sdk/bin"# Does not work
+            "PATH=/bin:${oldPath}:${FLUTTER_HOME}/bin:${FLUTTER_HOME}/bin/cache/dart-sdk/bin"# Does not work
           ];
         };
       };
```
Instead of the double `tar` + `jq` we could do `skopeo inspect docker-archive:/dev/stdin < ${image} | jq .Env[] | ...` but the basic idea is the same.

I'm not sure we should implement some variable referencing / escaping syntax, even if that's what Docker uses. The OCI spec and Dockerfile syntax are two rather different things.
