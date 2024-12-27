From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghostty: init at 1.0.0
Date: Fri, 27 Dec 2024 06:30:38 +0000
Message-ID: <368404.c2563372059@nixpkgs.nixlore.dev>
In-Reply-To: <368404@nixpkgs.nixlore.dev>
References: <368404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368404#issuecomment-2563372059
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At this point, I'd like to get the current package merged.

Are we in that much of a rush here? This is a quite a large, popular, and a bit complicated package. I think it'd be ok for us to take some time to clean things up a bit and make sure we land this in a good state -- it's only been 9 hours since this was originally submitted after all

>  it's not simple, it requires more than setting just -fsys flags, and then it still breaks.

Thanks for looking at all of this. I had only glanced at build.zig, and these dependencies seemed to be linked in the same way as all the others, so I figured it would be no different.

Some of these are totally out of scope for this PR, but I think it'd be worth it to link with glslang -- which does seem to mostly work OOTB

Here's a patch that does that, fixes some formatting/lint issues, and adds the NixOS test recommended above
```diff
diff --git a/nixos/tests/terminal-emulators.nix b/nixos/tests/terminal-emulators.nix
index 1affcbf3c8f7..3fc820d3ac8b 100644
--- a/nixos/tests/terminal-emulators.nix
+++ b/nixos/tests/terminal-emulators.nix
@@ -44,6 +44,8 @@ let

     germinal.pkg = p: p.germinal;

+    ghostty.pkg = p: p.ghostty;
+
     gnome-terminal.pkg = p: p.gnome-terminal;

     guake.pkg = p: p.guake;
diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 38bf66e654b2..aebd3f8e7293 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -7,10 +7,8 @@
   fetchFromGitHub,
   fontconfig,
   freetype,
-  git,
   glib,
-  gsettings-desktop-schemas,
-  gtk4,
+  glslang,
   harfbuzz,
   libadwaita,
   libGL,
@@ -20,7 +18,6 @@
   libXi,
   libXrandr,
   ncurses,
-  nix-update-script,
   nixosTests,
   oniguruma,
   pandoc,
@@ -82,14 +79,21 @@ stdenv.mkDerivation (finalAttrs: {
   # doCheck is set to false because unit tests currently fail inside the Nix sandbox.
   doCheck = false;
   doInstallCheck = true;
-
+
   deps = callPackage ./deps.nix { name = "${finalAttrs.pname}-cache-${finalAttrs.version}"; };

-  zigBuildFlags = [
-    "--system"
-    "${finalAttrs.deps}"
-    "-Dversion-string=${finalAttrs.version}"
-  ];
+  zigBuildFlags =
+    [
+      "--system"
+      "${finalAttrs.deps}"
+      "-Dversion-string=${finalAttrs.version}"
+    ]
+    # Some dependencies are vendored by default due to package availability issues in other repositories
+    # https://github.com/ghostty-org/ghostty/blob/35b9ceee2116331b83c0c86269394e2545070b0f/build.zig#L271-L280
+    # TODO: Use our spriv-cross & simdutf -@getchoo
+    ++ lib.mapAttrsToList (depName: package: "-fsys=${depName} --search-prefix ${lib.getLib package}") {
+      inherit glslang;
+    };

   zigCheckFlags = finalAttrs.zigBuildFlags;

@@ -120,11 +124,17 @@ stdenv.mkDerivation (finalAttrs: {
   NIX_LDFLAGS = [ "-lX11" ];

   nativeInstallCheckInputs = [
-      versionCheckHook
+    versionCheckHook
   ];

   versionCheckProgramArg = [ "--version" ];

+  passthru = {
+    tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      nixos = nixosTests.terminal-emulators.ghostty;
+    };
+  };
+
   meta = {
     homepage = "https://ghostty.org/";
     description = "Fast, native, feature-rich terminal emulator pushing modern features";
 ```
