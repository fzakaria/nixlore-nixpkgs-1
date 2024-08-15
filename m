From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stdenv: fix env pass through with structured attrs
Date: Thu, 15 Aug 2024 04:20:01 +0000
Message-ID: <334772.patch.f7c973d5def8@nixpkgs.nixlore.dev>
In-Reply-To: <334772@nixpkgs.nixlore.dev>
References: <334772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334772/commits/f7c973d5def8b79bbc824b565051062a240dc584
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using structured attributes, `env` attributes must not be
derivation arguments.

Fixes the following example:
```
let
  drv = stdenv.mkDerivation {
    name = "foo";
    __structuredAttrs = true;
    env.FOO = "foo";
  };
in
stdenv.mkDerivation drv.drvAttrs
```

Note that passthru takes precedence over env.

```
nix-repl> (stdenv.mkDerivation {
            name = "foo";
            env.FOO = "foo";
            passthru.FOO = "bar";
          }).FOO
"bar"
```
---
 pkgs/stdenv/generic/make-derivation.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3068ad726658..cfe8e50356ed 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -641,8 +641,14 @@ extendDerivation
    # Pass through extra attributes that are not inputs, but
    # should be made available to Nix expressions using the
    # derivation (e.g., in assertions).
+   #
+   # For structured attributes, we do not want checkedEnv to end up in
+   # derivation arguments (i.e. drvAttrs) to allow reusing them as mkDerivation
+   # argument again (checkedEnv does not allow collisions between derivation
+   # arguments and `env` contents).
+   optionalAttrs (envIsExportable && __structuredAttrs) checkedEnv //
    passthru)
-  (derivation (derivationArg // optionalAttrs envIsExportable checkedEnv));
+  (derivation (derivationArg // optionalAttrs (envIsExportable && !__structuredAttrs) checkedEnv));
 
 in
 {
