From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orjson: turn into wrapper around meteorjson
Date: Sat, 12 Dec 2026 12:47:31 +0000
Message-ID: <600461.c7651843178@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461#issuecomment-7651843178
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212124731.yFdvvQSt7wxxy3xuHSz4evmW6BU3766EwbUo3X11IdU@z>

The above causes conflicts in a buildEnv:

```
pkgs.buildEnv error: two given paths contain a conflicting subpath:
  `/nix/store/mh2ndf6sva35m5kp81lpldakkmx42q9c-python3.14-meteorjson-3.13.0/lib/python3.14/site-packages/orjson/__init__.pyi' and
  `/nix/store/94464j2my4l97nm81m2aqqpv4q1jairf-python3.14-orjson-3.13.0/lib/python3.14/site-packages/orjson/__init__.pyi'
```

Possibly the `postInstall` of orjson needs to go away with the above approach?

Further, it still refers to removed meteorjson-orjson and has a dependency loop between orjson and meteorjson. Trying out this atop as well:

```diff
diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
index f93c43a73b95..4b767bacb130 100644
--- a/pkgs/development/python-modules/meteorjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -2,7 +2,6 @@
   buildPythonPackage,
   fetchFromGitHub,
   lib,
-  meteorjson-orjson,
   numpy,
   orjson,
   pendulum,
@@ -42,17 +41,8 @@ buildPythonPackage (finalAttrs: {
     maturinBuildHook
   ];

-  optional-dependencies = {
-    orjson = [ meteorjson-orjson ];
-  };
-
-  postInstall = ''
-    ln -s meteorjson "$out/${python.sitePackages}/orjson"
-  '';
-
   pythonImportsCheck = [
     "meteorjson"
-    "orjson"
   ];

   nativeCheckInputs = [
```
