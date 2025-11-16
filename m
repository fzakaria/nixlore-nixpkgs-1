From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dawarich: init at 0.37.3, nixos/dawarich: init
Date: Sun, 16 Nov 2025 23:32:03 +0000
Message-ID: <423867.rc2532321018@nixpkgs.nixlore.dev>
In-Reply-To: <423867.rc2532254678@nixpkgs.nixlore.dev>
References: <423867@nixpkgs.nixlore.dev> <423867.rc2532254678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423867#discussion_r2532321018
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
> @@ -0,0 +1,165 @@
> [...]
> +      # and https://github.com/ruby/openssl/issues/949#issuecomment-3370358680
> +      ./0002-openssl-hotfix.diff
> +    ];
> +    postPatch = ''
> +      substituteInPlace ./Gemfile \
> +        --replace-fail "ruby File.read('.ruby-version').strip" "ruby '>= 3.4.0'"
> +    '';
> +  };

This is needed for the update script, since bundix needs to run on the patched source (all of these patches are related to `Gemfile` or `Gemfile.lock`). See https://github.com/diogotcorreia/nixpkgs/blob/b1d2c4e179293110de31d66027282334a672e7f0/pkgs/by-name/da/dawarich/update.sh#L32-L36
I'll add a comment to make this more clear, thanks :ok_hand: 

I'm not sure what you mean by `unpatchedSource` tho, couldn't find anything grepping nixpkgs. Do you mean adding it as an attr like `sources` and `gemset`, or an attr of `stdenv.mkDerivation`?

i.e., this (option 1)?

```diff
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index a4809a314740..41dc702d74c9 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -12,24 +12,24 @@
   stdenv,
   tailwindcss_3,

-  sources ? ./sources.json,
+  sources ? lib.importJSON ./sources.json,
   gemset ? import ./gemset.nix,
+  unpatchedSource ? fetchFromGitHub {
+    owner = "Freika";
+    repo = "dawarich";
+    tag = sources.version;
+    inherit (sources) hash;
+  },
 }:
 let
   ruby = ruby_3_4;
-  sources' = lib.importJSON sources;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dawarich";
-  inherit (sources') version;
+  inherit (sources) version;

   src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "Freika";
-      repo = "dawarich";
-      tag = finalAttrs.version;
-      inherit (sources') hash;
-    };
+    src = unpatchedSource;
     patches = [
       # bundix and bundlerEnv fail with system-specific gems
       ./0001-build-ffi-gem.diff
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {

   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = sources'.npmHash;
+    hash = sources.npmHash;
   };

   RAILS_ENV = "production";
```

or this (option 2)?

```diff
diff --git a/pkgs/by-name/da/dawarich/package.nix b/pkgs/by-name/da/dawarich/package.nix
index a4809a314740..5284ab82be97 100644
--- a/pkgs/by-name/da/dawarich/package.nix
+++ b/pkgs/by-name/da/dawarich/package.nix
@@ -23,13 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "dawarich";
   inherit (sources') version;

+  unpatchedSource = fetchFromGitHub {
+    owner = "Freika";
+    repo = "dawarich";
+    tag = finalAttrs.version;
+    inherit (sources') hash;
+  };
+
   src = applyPatches {
-    src = fetchFromGitHub {
-      owner = "Freika";
-      repo = "dawarich";
-      tag = finalAttrs.version;
-      inherit (sources') hash;
-    };
+    src = finalAttrs.unpatchedSource;
     patches = [
       # bundix and bundlerEnv fail with system-specific gems
       ./0001-build-ffi-gem.diff
```
