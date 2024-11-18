From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 18 Nov 2024 19:51:42 +0000
Message-ID: <355053.rc1847164208@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1847064860@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1847064860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1847164208
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
> @@ -594,6 +594,24 @@ To install the package `yarnInstallHook` uses both `npm` and `yarn` to cleanup p
> [...]
> +The above works well with `yarn` version 1. However, `yarn-berry` introduced a new version of lockfiles, which will not work with classic `yarn`. To still be able to use `fetchYarnDeps` with `yarn-berry`, you will need to supply the source folder containing the `yarn.lock`  and the corresponding project files, and the version of the lockfile:
> +
> +```nix
> +yarnOfflineCache = fetchYarnDeps {
> +    src = "${src}/web";
> +    yarnVersion = 3;
> +    hash = "...";
> +  };

yeah, me too. This works:
```diff
diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index 90057be587d6..e6bda1c67038 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -153,7 +153,10 @@ in

               export HOME="$NIX_BUILD_TOP"
               export YARN_ENABLE_TELEMETRY=0
-
+              yarnLock=''${yarnLock:=$PWD/yarn.lock}
+              DIR=$(dirname $yarnLock)
+              cp $DIR/yarn.lock $DIR/package.json $HOME/
+              chmod +w $HOME/yarn.lock $HOME/package.json
               yarn config set enableGlobalCache false
               yarn config set cacheFolder $out
               yarn config set supportedArchitectures --json "$(cat ${./yarn-berry-supported-archs.json})"
diff --git a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
index dda298b51a02..d3864be70ea0 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/tests/default.nix
@@ -26,12 +26,12 @@
     sha256 = "sha256-VPnyqN6lePQZGXwR7VhbFnP7/0/LB621RZwT1F+KzVQ=";
   };
   berry_3 = testers.invalidateFetcherByDrvHash fetchYarnDeps {
-    src = ./berry_3;
+    yarnLock = "${./berry_3}/yarn.lock";
     yarnVersion = 3;
     sha256 = "sha256-eiVOpRHuAS7zb6JpCzS3TIHbqQU+wCrMItzZGrE6Fbo=";
   };
   berry_4 = testers.invalidateFetcherByDrvHash fetchYarnDeps {
-    src = ./berry_4;
+    yarnLock = "${./berry_4}/yarn.lock";
     yarnVersion = 4;
     sha256 = "sha256-Eq37qKn5P7rkufJBhME0OG/3BsWlCsFYVnWHP5uVhAQ=";
   };
```
