From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-firewall-tool: fix cross-compilation
Date: Sat, 04 Jan 2025 12:50:22 +0000
Message-ID: <370712.rc1903095048@nixpkgs.nixlore.dev>
In-Reply-To: <370712.rc1902251304@nixpkgs.nixlore.dev>
References: <370712@nixpkgs.nixlore.dev> <370712.rc1902251304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370712#discussion_r1903095048
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
> @@ -6,14 +6,15 @@
> [...]
>    name = "nixos-firewall-tool";
>  
>    src = builtins.filterSource (name: _: !(lib.hasSuffix ".nix" name)) ./.;
>  
>    strictDeps = true;
>    buildInputs = [ bash ];
>    nativeBuildInputs = [ installShellFiles ];
> +  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ shellcheck-minimal ];

Yes, this isn't necessary.

```diff
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index 9c1aa059d32d..82828bca7320 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -14,7 +14,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   strictDeps = true;
   buildInputs = [ bash ];
   nativeBuildInputs = [ installShellFiles ];
-  nativeCheckInputs = lib.optionals finalAttrs.doCheck [ shellcheck-minimal ];
+  nativeCheckInputs = [ shellcheck-minimal ];
 
   postPatch = ''
     patchShebangs --host nixos-firewall-tool
@@ -27,9 +27,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   '';
 
   # Skip shellcheck if GHC is not available, see writeShellApplication.
-  doCheck =
-    lib.meta.availableOn stdenvNoCC.buildPlatform shellcheck-minimal.compiler
-    && (builtins.tryEval shellcheck-minimal.compiler.outPath).success;
+  doCheck = false;
   checkPhase = ''
     shellcheck nixos-firewall-tool
   '';
```

```console
$ nix derivation show -f . nixos-firewall-tool | grep -i shellcheck
      "checkPhase": "shellcheck nixos-firewall-tool\n",
```
