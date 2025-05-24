From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: no-broken-symlinks: fail on links to /build?
Date: Sat, 24 May 2025 13:07:40 +0000
Message-ID: <410508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/410508
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/376261 restricted no-broken-symlinks.sh to only check for files in /nix but one of my packages made a link to its build dir (`/build/...`) which obviously didn't work:
```
  1166629      4 lrwxrwxrwx   1 nix      nix             27 Jan  1  1970 /nix/store/wda36yqz0jq2gw6xcr0fxjfh9xpiblkw-cryptpad-2025.3.0/lib/node_modules/cryptpad/www/components/tweetnacl -> /build/source/src/tweetnacl
```

I think it'd make sense to forbid any link that start with `/build`  -- the likelyhood of false positive look small to me. Perhaps something like this:
```
diff --git a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
index c51e4ae22ce2..15091542f234 100644
--- a/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
+++ b/pkgs/build-support/setup-hooks/no-broken-symlinks.sh
@@ -51,6 +51,11 @@ noBrokenSymlinks() {
       symlinkTarget="$(realpath --no-symlinks --canonicalize-missing "$pathParent/$symlinkTarget")"
     fi
 
+    if [[ $symlinkTarget = /build/* ]]; then
+      nixErrorLog "the symlink $path points to /build directory: $symlinkTarget"
+      numDanglingSymlinks+=1
+      continue
+    fi
     if [[ $symlinkTarget != "$NIX_STORE"/* ]]; then
       nixInfoLog "symlink $path points outside the Nix store; ignoring"
       continue
```

~~Bonus question, I tried the above but it doesn't look like the hook is run for `buildNpmPackage` -- any idea about that?...~~
~~I tried adding `../../../build-support/setup-hooks/no-broken-symlinks.sh` to `pkgs/by-name/cr/cryptpad/package.nix` 's `nativeBuildInputs` but that didn't seem to get it to run either, perhaps it runs before postInstall...?
I didn't do enough homework to figure out the magic behind hooks (yet)~~

EDIT: scratch that, I got this to work locally without any other change except this diff, and a few workarounds to get dependencies to rebuild (ugh)
```
cryptpad> ERROR: noBrokenSymlinks: the symlink /nix/store/vvbl6x57zhv3m3n6fgn7wykyvidp31ad-cryptpad-2025.3.0/lib/node_modules/cryptpad/www/components/tweetnacl points to /build directory: /build/source/src/tweetnacl
cryptpad> ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```
So if idea is acceptable I'll open a PR with that to staging.

Thanks

cc @ConnorBaker @emilazy

---
GitHub: https://github.com/NixOS/nixpkgs/issues/410508
