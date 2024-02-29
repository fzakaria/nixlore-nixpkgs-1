From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] rocmPackages_6: init at 6.0.2(?)
Date: Thu, 29 Feb 2024 23:02:06 +0000
Message-ID: <289187.c1972119082@nixpkgs.nixlore.dev>
In-Reply-To: <289187@nixpkgs.nixlore.dev>
References: <289187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289187#issuecomment-1972119082
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since so far you did not rebase this branch to get rid of that issue with `libjpeg-turbo` I had a look at the diff between our branches again, and added a few commits with your changes to mine. I hope that's OK for you.

The only changes that I did not take so far where these (diff from my perspective).
```diff
diff --git a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
index 8c3d0cdc976d..149c9b23c933 100644
--- a/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-runtime/default.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-runtime";
-  version = "6.0.2";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
@@ -45,6 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     patchShebangs image/blit_src/create_hsaco_ascii_file.sh
     patchShebangs core/runtime/trap_handler/create_trap_handler_header.sh
+    patchShebangs image/blit_src/create_hsaco_ascii_file.sh
     patchShebangs core/runtime/blit_shaders/create_blit_shader_header.sh
 
     substituteInPlace CMakeLists.txt \
diff --git a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
index 99a1d3c542d1..9e88f1c7d9f1 100644
--- a/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
+++ b/pkgs/development/rocm-modules/6/rocm-thunk/default.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rocm-thunk";
-  version = "6.0.2";
+  version = "6.0.0";
 
   src = fetchFromGitHub {
     owner = "ROCm";
```

I was under the impression that there would be more differences between our branches. Last time I looked I thought there  were a bunch of different hashes. I did not see a lot of that now, so there's not really a lot that I would ask in a review in terms of code, besides asking who's version numbers in the above diff are right and why you did https://github.com/NixOS/nixpkgs/pull/287846/commits/23a4e3ba65c66748a912d0434db8b8a2925a7619 and https://github.com/NixOS/nixpkgs/pull/287846/commits/de5d15dd586c3213c2acfac273966267d764b689, since those packages built for me without the changes.
