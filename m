From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Move in-tree kernel modules to separate derivation output
Date: Fri, 25 Jul 2025 18:28:22 +0000
Message-ID: <423933.r3056423086@nixpkgs.nixlore.dev>
In-Reply-To: <423933@nixpkgs.nixlore.dev>
References: <423933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423933#pullrequestreview-3056423086
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the long delay in reviewing; I’ve been busy lately.

I found the time to investigate what’s going on here as part of my further work on splitting up kernel outputs. It turns out that the Linux build system doesn’t care about the `modules` environment variable, but that it instead triggers a confusing behaviour in Make.

GitHub suggestions don’t make it convenient to show changes in the rest of the file, so here’s my proposed diff on top of your changes, including an explanation of the weird errors we were getting:
```diff
diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 7f22606c83..eb00132f26 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -183,6 +183,8 @@
         ];
       })
       // {
+        __structuredAttrs = true;
+
         passthru = rec {
           inherit
             version
@@ -309,17 +311,17 @@
 
           # reads the existing .config file and prompts the user for options in
           # the current kernel source that are not found in the file.
-          make $makeFlags "''${makeFlagsArray[@]}" oldconfig
+          make "''${makeFlags[@]}" oldconfig
           runHook postConfigure
 
-          make $makeFlags "''${makeFlagsArray[@]}" prepare
+          make "''${makeFlags[@]}" prepare
           actualModDirVersion="$(cat $buildRoot/include/config/kernel.release)"
           if [ "$actualModDirVersion" != "${modDirVersion}" ]; then
             echo "Error: modDirVersion ${modDirVersion} specified in the Nix expression is wrong, it should be: $actualModDirVersion"
             exit 1
           fi
 
-          buildFlagsArray+=("KBUILD_BUILD_TIMESTAMP=$(date -u -d @$SOURCE_DATE_EPOCH)")
+          buildFlags+=("KBUILD_BUILD_TIMESTAMP=$(date -u -d @$SOURCE_DATE_EPOCH)")
 
           cd $buildRoot
         '';
@@ -345,20 +347,6 @@
             "INSTALL_DTBS_PATH=${placeholder "out"}/dtbs"
           ];
 
-        # We have a derivation output named "modules", but the kernel build
-        # system consumes an environment variable named "modules", which
-        # means a different thing, so we unset our definition here and
-        # consume it later via __structuredAttrs.
-        preBuild = lib.optionalString isModular ''
-          unset modules
-        '';
-
-        # Some fixup hooks expect environment variables to be set for all
-        # outputs, so we undo what we did in preBuild.
-        preFixup = lib.optionalString isModular ''
-          modules=${placeholder "modules"}
-        '';
-
         preInstall =
           let
             # All we really need to do here is copy the final image and System.map to $out,
@@ -413,7 +401,7 @@
             '';
           in
           ''
-            installFlagsArray+=("-j$NIX_BUILD_CORES")
+            installFlags+=("-j$NIX_BUILD_CORES")
             export HOME=${installkernel}
           '';
 
@@ -450,13 +438,11 @@
           mkdir -p $dev
           cp vmlinux $dev/
           if [ -z "''${dontStrip-}" ]; then
-            installFlagsArray+=("INSTALL_MOD_STRIP=1")
+            installFlags+=("INSTALL_MOD_STRIP=1")
           fi
 
-          make modules_install $makeFlags "''${makeFlagsArray[@]}" \
-            $installFlags "''${installFlagsArray[@]}"
-          unlink ${placeholder "modules"}/lib/modules/${modDirVersion}/build
-          rm -f ${placeholder "modules"}/lib/modules/${modDirVersion}/source
+          make modules_install "''${makeFlags[@]}" "''${installFlags[@]}"
+          unlink $modules/lib/modules/${modDirVersion}/build
 
           mkdir -p $dev/lib/modules/${modDirVersion}/{build,source}
 
@@ -468,7 +454,7 @@
           cd $dev/lib/modules/${modDirVersion}/source
 
           cp $buildRoot/{.config,Module.symvers} $dev/lib/modules/${modDirVersion}/build
-          make modules_prepare $makeFlags "''${makeFlagsArray[@]}" O=$dev/lib/modules/${modDirVersion}/build
+          make modules_prepare "''${makeFlags[@]}" O=$dev/lib/modules/${modDirVersion}/build
 
           # For reproducibility, removes accidental leftovers from a `cc1` call
           # from a `try-run` call from the Makefile
@@ -584,6 +570,20 @@
 
         makeFlags = [
           "O=$(buildRoot)"
+
+          # We have a `modules` variable in the environment for our
+          # split output, but the kernel Makefiles also define their
+          # own `modules` variable. Their definition wins, but Make
+          # remembers that the variable was originally from the
+          # environment and exports it to all the build recipes. This
+          # breaks the build with an “Argument list too long” error due
+          # to passing the huge list of every module object file in the
+          # environment of every process invoked by every build recipe.
+          #
+          # We use `--eval` here to undefine the inherited environment
+          # variable before any Makefiles are read, ensuring that the
+          # kernel’s definition creates a new, unexported variable.
+          "--eval=undefine modules"
         ] ++ commonMakeFlags;
 
         passthru = { inherit commonMakeFlags; };
```
The reason I turn on `__structuredAttrs` again here is because we need a Make flag with a space in it; without `__structuredAttrs`, we would have to do an escaping dance that would need to be adjusted with `__structuredAttrs`, or else append it in Bash phase code. Since we’re working towards turning on `__structuredAttrs` by default, it’s best to switch it on now and avoid introducing something we’ll have to fix up later. I also dropped `rm -f ${placeholder "modules"}/lib/modules/${modDirVersion}/source` as it doesn’t seem to be necessary any more. (Ideally the `__structuredAttrs` port would be in a separate commit, as before.)

One additional nit is that “nixos/kernel: obtain in-tree kernel modules via the modules output” should come before “linux: install kernel modules to separate output” – `lib.getOutput` will fall back to `out` when the requested output isn’t available, so it’s safe to do it beforehand, and the intermediate state in the current ordering breaks NixOS.

Thanks for working on this and sorry for the back and forth; let me know if you think this diff looks good. I would be happy for you to squash it in with a `Co-authored-by: Emily <vcs@emily.moe>`, or I can force‐push amended commits to your PR branch, or we can discuss it further if you’d like.
