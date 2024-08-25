From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 25 Aug 2024 13:06:41 +0000
Message-ID: <329721.rc1730335206@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1712952629@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1712952629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1730335206
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,175 @@
> [...]
> +            --prefix PATH : "$xar/bin" \
> +            --suffix PATH : "$libxslt/bin" \
> +            --add-flags -- \
> +            --add-flags "$src/xar/test/run-all.py"
> +        '';
> +  };
> +
> +  passthru.updateScript = gitUpdater { };

The update script should work once Nixpkgs contains the next nix-update release. Tested after manually bumping `nix-update` to unreleased commit and rolling back `xar` to a previous release.
```diff
diff --git a/pkgs/by-name/ni/nix-update/package.nix b/pkgs/by-name/ni/nix-update/package.nix
index db47d4b5abd6..21f53318d0da 100644
--- a/pkgs/by-name/ni/nix-update/package.nix
+++ b/pkgs/by-name/ni/nix-update/package.nix
@@ -9,14 +9,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "nix-update";
-  version = "1.5.0";
+  version = "unstable-2024-08-21";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = pname;
-    rev = version;
-    hash = "sha256-zWkJs6anDddTiUestnqGVfG1GErLJr5EarWI3DcKZpU=";
+    rev = "737121eccb67542e8c004c64da833fede2e80c64";
+    hash = "sha256-xn0dC4M3mfItxP+s3/v3Hz/CSKp74VH/gMfufKxl9/4=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
index 4ad071f36a1f..c77b75b3c09c 100644
--- a/pkgs/by-name/xa/xar/package.nix
+++ b/pkgs/by-name/xa/xar/package.nix
@@ -31,13 +31,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xar";
-  version = "498";
+  version = "496";
 
   src = fetchFromGitHub {
     owner = "apple-oss-distributions";
     repo = "xar";
     rev = "xar-${finalAttrs.version}";
-    hash = "sha256-RyWeR/ZnDBHIZhwzVxETdrTTPQA2VgsLZegRkxX1240=";
+    hash = "sha256-MpV93JstGuoKJJWhG3Tckv1q2N3mTVg60LSDAGqoCOQ=";
   };
 
   # Update patch set with
```
Running `nix develop --file maintainers/scripts/update.nix --argstr package xar` bumps the `xar` version and updates `hash` as expected.
