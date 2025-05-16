From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cambalache: 0.90.4 -> 0.94.1
Date: Fri, 16 May 2025 19:00:54 +0000
Message-ID: <399271.rc2093545667@nixpkgs.nixlore.dev>
In-Reply-To: <399271.patch.e2aca927512f@nixpkgs.nixlore.dev>
References: <399271@nixpkgs.nixlore.dev> <399271.patch.e2aca927512f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399271#discussion_r2093545667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  wayland-scanner,
> +  wlroots_0_18,
> +  libxkbcommon,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "casilda";
> +  version = "0.2.0-unstable-2025-03-24";

After some testing, this version causes a crash for me https://gitlab.gnome.org/jpu/casilda/-/issues/11

We will need to go back to 0.2.0 and cherry-pick the build fix.

```patch
diff --git a/pkgs/by-name/ca/casilda/package.nix b/pkgs/by-name/ca/casilda/package.nix
index 88ca0b5f36f2..3b702edeb455 100644
--- a/pkgs/by-name/ca/casilda/package.nix
+++ b/pkgs/by-name/ca/casilda/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -18,7 +19,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "casilda";
-  version = "0.2.0-unstable-2025-03-24";
+  version = "0.2.0";
 
   outputs = [
     "out"
@@ -29,10 +30,19 @@ stdenv.mkDerivation (finalAttrs: {
     domain = "gitlab.gnome.org";
     owner = "jpu";
     repo = "casilda";
-    rev = "9b3a497e693c85ace09f630f15cb1f9eff015c83";
-    hash = "sha256-2X4syV9p2LdavkC4QZd2W5O57h3uWHobsx5E5cRr/xU=";
+    tag = finalAttrs.version;
+    hash = "sha256-wTYx4Wj8u52+yNc/A5Lg0zqmhKh8X0q99e+TilpUrC4=";
   };
 
+  patches = [
+    # Fix missing clock_gettime function
+    # https://gitlab.gnome.org/jpu/casilda/-/merge_requests/4
+    (fetchpatch {
+      url = "https://gitlab.gnome.org/jpu/casilda/-/commit/dcebb8e67d6dc7c47332d1c76a1d5bf60eaee7b1.patch";
+      hash = "sha256-l3zu29PPRwzDuoeoqUs4Gi3JziyZ9vDdqvRfz7GQ4Sw=";
+    })
+  ];
+
   depsBuildBuild = [
     pkg-config
   ];
```
