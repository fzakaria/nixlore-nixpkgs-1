From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] normcap: 0.4.4 -> 0.5.2
Date: Wed, 03 Jan 2024 13:12:59 +0000
Message-ID: <278448.c1875354601@nixpkgs.nixlore.dev>
In-Reply-To: <278448@nixpkgs.nixlore.dev>
References: <278448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278448#issuecomment-1875354601
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I had to add the `substituteInPlace` which is pretty ugly to avoid this error:

This can easily be fixed properly be adding `pytest-cov` to `nativeCheckInputs`:
```diff
diff --git a/pkgs/by-name/no/normcap/package.nix b/pkgs/by-name/no/normcap/package.nix
index 3b538329965d..27ff118ed9a7 100644
--- a/pkgs/by-name/no/normcap/package.nix
+++ b/pkgs/by-name/no/normcap/package.nix
@@ -52,13 +52,6 @@ ps.buildPythonApplication rec {
     ps.toml
   ];

-  postPatch = ''
-     substituteInPlace pyproject.toml \
-       --replace "\"--cov\"," "" \
-       --replace "\"--cov-report=xml\"," "" \
-       --replace "\"--cov-report=html\"," ""
-  '';
-
   preFixup = ''
     makeWrapperArgs+=(
       "''${qtWrapperArgs[@]}"
@@ -70,6 +63,7 @@ ps.buildPythonApplication rec {
   nativeCheckInputs = wrapperDeps ++ [
     ps.pytestCheckHook
     ps.pytest-qt
+    ps.pytest-cov
     ps.toml
   ] ++ lib.optionals stdenv.isLinux [
     ps.pytest-xvfb
```
