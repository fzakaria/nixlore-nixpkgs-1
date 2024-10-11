From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-search-cli: unstable-2023-09-12 -> v0.2.0+commit.7d6b4c5
Date: Fri, 11 Oct 2024 02:58:54 +0000
Message-ID: <347778.rc1796360364@nixpkgs.nixlore.dev>
In-Reply-To: <347778.rc1795980010@nixpkgs.nixlore.dev>
References: <347778@nixpkgs.nixlore.dev> <347778.rc1795980010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347778#discussion_r1796360364
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
> @@ -1,33 +1,46 @@
> [...]
> +    rev = "7d6b4c501ee448dc2e5c123aa4c6d9db44a6dd12";
> +    hash = srcHash;
>    };
> +  inherit vendorHash;
>  
> -  vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
> -
> -  passthru.updateScript = unstableGitUpdater {

`passthru.updateScript` is for:
```
nix-shell maintainers/scripts/update.nix --argstr package nix-search-cli
```
But `unstableGitUpdater` does not handle `vendorHash`, I'll suggest using `nix-update-script` instead:
```diff
diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
index daf80cf9a772..5e21f46dc098 100644
--- a/pkgs/by-name/ni/nix-search-cli/package.nix
+++ b/pkgs/by-name/ni/nix-search-cli/package.nix
@@ -1,27 +1,24 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
-, unstableGitUpdater
+, nix-update-script
 }:
 
-buildGoModule {
+buildGoModule rec {
   pname = "nix-search-cli";
   version = "0-unstable-2023-09-12";
 
   src = fetchFromGitHub {
     owner = "peterldowns";
     repo = "nix-search-cli";
-    rev = "f3f1c53c72dadac06472a7112aeb486ab5dda695";
+    rev = "v${version}";
     hash = "sha256-YM1Lf7py79rU8aJE0PfQaMr5JWx5J1covUf1aCjRkc8=";
   };
 
   vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
 
-  passthru.updateScript = unstableGitUpdater {
-    # Almost every commit is tagged as "release-<unix-time>-<commit>", software doesn't keep track of its version
-    # Using 0 feels closer to what the tagging is trying to express
-    hardcodeZeroVersion = true;
-  };
+  # Only consider tags/releases start with `v`
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(.*)" ]; };
```
After the above changes, run
```
nix-shell maintainers/scripts/update.nix --argstr package nix-search-cli
```
and then nix-update-script will automatically update all things, and provide this diff:
```diff
diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
index 5e21f46dc098..73ded22e9238 100644
--- a/pkgs/by-name/ni/nix-search-cli/package.nix
+++ b/pkgs/by-name/ni/nix-search-cli/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "nix-search-cli";
-  version = "0-unstable-2023-09-12";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "peterldowns";
     repo = "nix-search-cli";
     rev = "v${version}";
-    hash = "sha256-YM1Lf7py79rU8aJE0PfQaMr5JWx5J1covUf1aCjRkc8=";
+    hash = "sha256-0Zms/QVCUKxILLLJYsaodSW64DJrVr/yB13SnNL8+Wg=";
   };
 
-  vendorHash = "sha256-JDOu7YdX9ztMZt0EFAMz++gD7n+Mn1VOe5g6XwrgS5M=";
+  vendorHash = "sha256-RZuB0aRiMSccPhX30cGKBBEMCSvmC6r53dWaqDYbmyA=";
 
   # Only consider tags/releases start with `v`
   passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=^v(.*)" ]; };
```
