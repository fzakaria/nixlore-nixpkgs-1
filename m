From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314: 3.14.0a2 -> 3.14.0a4
Date: Thu, 16 Jan 2025 14:26:02 +0000
Message-ID: <366127.c2595871292@nixpkgs.nixlore.dev>
In-Reply-To: <366127@nixpkgs.nixlore.dev>
References: <366127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366127#issuecomment-2595871292
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> currently brokeen, because something started referencing openssl.dev

As a result of git bisect, this was the commit that broke our build.
https://github.com/python/cpython/pull/127302

If I delete the following line, I can build, but I have no idea why. 🤷
https://github.com/python/cpython/blob/f26daa9470925120f6336ca508f7ea193b00a3f4/Lib/sysconfig/__main__.py#L238

```diff
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index c5bb4b556432..c9659d6cbdc6 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -294,7 +294,7 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
   ] ++ optionals (pythonOlder "3.12") [
     # https://github.com/python/cpython/issues/90656
     ./loongarch-support.patch
-  ] ++ optionals (pythonAtLeast "3.12") [
+  ] ++ optionals (pythonAtLeast "3.12" && pythonOlder "3.14") [
     ./3.12/CVE-2024-12254.patch
   ] ++ optionals (pythonAtLeast "3.11" && pythonOlder "3.13") [
     # backport fix for https://github.com/python/cpython/issues/95855
@@ -337,6 +337,9 @@ in with passthru; stdenv.mkDerivation (finalAttrs: {
     substituteInPlace "Lib/tkinter/tix.py" --replace-fail \
       "os.environ.get('TIX_LIBRARY')" \
       "os.environ.get('TIX_LIBRARY') or '${tclPackages.tix}/lib'"
+  '' + optionalString (pythonAtLeast "3.14") ''
+    substituteInPlace "Lib/sysconfig/__main__.py" \
+      --replace-fail "json.dump(get_config_vars(), f, indent=2)" "..."
   '';
 
   env = {
```
