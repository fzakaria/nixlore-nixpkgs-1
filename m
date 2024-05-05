From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autoPatchelfHook: allow building on all platforms
Date: Sun, 05 May 2024 03:26:44 +0000
Message-ID: <308994.c2094566844@nixpkgs.nixlore.dev>
In-Reply-To: <308994@nixpkgs.nixlore.dev>
References: <308994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308994#issuecomment-2094566844
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disabling autoPatchelfHook for non-ELF target platforms is trivial but I don’t think it makes much sense to do that. Unlike auditTmpdir, autoPatchelfHook is explicitly added to nativeBuildInputs, _conditionally_ in most cases, and otherwise the package is already limited to ELF platforms anyway. And technically it _can_ run for non-ELF target platforms, although I can’t think of any practical use case (but that doesn’t mean there isn’t one).

```diff
diff --git a/pkgs/build-support/setup-hooks/auto-patchelf.sh b/pkgs/build-support/setup-hooks/auto-patchelf.sh
index 783ea45f8eeb..8a9c8b18df25 100644
--- a/pkgs/build-support/setup-hooks/auto-patchelf.sh
+++ b/pkgs/build-support/setup-hooks/auto-patchelf.sh
@@ -97,7 +97,7 @@ autoPatchelfPostFixup() {
     # So what we do here is basically run in postFixup and emulate the same
     # behaviour as fixupOutputHooks because the setup hook for patchelf is run in
     # fixupOutput and the postFixup hook runs later.
-    if [[ -z "${dontAutoPatchelf-}" ]]; then
+    if [[ -z "${dontAutoPatchelf-@dontAutoPatchelfByDefault@}" ]]; then
         autoPatchelf -- $(for output in $(getAllOutputNames); do
             [ -e "${!output}" ] || continue
             echo "${!output}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cefad4d25783..71dc7998dd48 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -192,6 +192,9 @@ with pkgs;
     substitutions = {
       pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
       autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
+      # Do not run autoPatchelfHook by default if the target platform executable
+      # format is not ELF.
+      dontAutoPatchelfByDefault = lib.optionalString (!stdenv.targetPlatform.isElf) "true";
     };
   } ../build-support/setup-hooks/auto-patchelf.sh;
```
