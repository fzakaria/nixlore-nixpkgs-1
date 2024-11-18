From: "octvs" <octvs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.papis: 0.13 -> 0.14
Date: Mon, 18 Nov 2024 15:24:10 +0000
Message-ID: <354823.c2483366344@nixpkgs.nixlore.dev>
In-Reply-To: <354823@nixpkgs.nixlore.dev>
References: <354823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354823#issuecomment-2483366344
X-GitHub-Login: octvs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The upstream used `==` as of version 2.1.0. https://github.com/lukasschwab/arxiv.py/blob/39b13caccf2e9b3b50732826e66d242379befc7f/setup.py#L14

Yes, I accidentally checked the `requirements.txt` from `2.1.3`, which has the
`~=`.

> Why not package the latest version, 2.1.3?

I initially packaged arxiv version `2.1.0` following upstream flake at papis
repo [1]. Testing `papis` locally with version `2.1.3` successfully gets
articles, so if you agree I can update the derivation with the following patch:

```diff
diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index 56f0283dc8bd..d047ef923527 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -10,14 +10,14 @@
 }:
 buildPythonPackage rec {
   pname = "arxiv";
-  version = "2.1.0";
+  version = "2.1.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lukasschwab";
     repo = "arxiv.py";
     rev = "refs/tags/${version}";
-    hash = "sha256-2+Wyu4nQip9NDdJ1jHLRPcn21gpGFEfVz3zDruYZpeo=";
+    hash = "sha256-Niu3N0QTVxucboQx1FQq1757Hjj1VVWeDZn7O7YtjWY=";
   };
 
   build-system = [ setuptools ];
```

After applying this it builds even with the following:

```diff
diff --git a/pkgs/development/python-modules/arxiv/default.nix b/pkgs/development/python-modules/arxiv/default.nix
index 56f0283dc8bd..f503a3c307b8 100644
--- a/pkgs/development/python-modules/arxiv/default.nix
+++ b/pkgs/development/python-modules/arxiv/default.nix
@@ -22,11 +22,6 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "feedparser"
-    "requests"
-  ];
-
   dependencies = [
     feedparser
     requests
```

Since those deps satisfy the version requirement. What is the best course
of action: To not use `pythonRelaxDeps` unnecessarily or to use it when
possible to "directly-translate" `requirements.txt`?

[1]: https://github.com/papis/papis/blob/340e7f61817f00d24f163e1a0a32877f65d1dda8/flake.nix#L37
