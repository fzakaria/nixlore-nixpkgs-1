From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-your-shell: Add generate-config script
Date: Wed, 26 Mar 2025 08:54:50 +0000
Message-ID: <383164.r2716332709@nixpkgs.nixlore.dev>
In-Reply-To: <383164@nixpkgs.nixlore.dev>
References: <383164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383164#pullrequestreview-2716332709
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you can also do, to reduce the diff size, is to use this construction:

```diff
diff --git i/pkgs/by-name/ni/nix-your-shell/package.nix w/pkgs/by-name/ni/nix-your-shell/package.nix
index bda305c30d35..e5742216f9ca 100644
--- i/pkgs/by-name/ni/nix-your-shell/package.nix
+++ w/pkgs/by-name/ni/nix-your-shell/package.nix
@@ -3,6 +3,8 @@
   rustPlatform,
   fetchFromGitHub,
   nix-update-script,
+  runCommand,
+  nix-your-shell,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "nix-your-shell";
@@ -18,6 +20,15 @@ rustPlatform.buildRustPackage rec {
   useFetchCargoVendor = true;
   cargoHash = "sha256-zQpK13iudyWDZbpAN8zm9kKmz8qy3yt8JxT4lwq4YF0=";
 
+  passthru = {
+    generate-config =
+      shell:
+      runCommand "nix-your-shell-config" { } ''
+        ${lib.getExe nix-your-shell} ${lib.escapeShellArg shell} >> "$out"
+      '';
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     mainProgram = "nix-your-shell";
     description = "`nix` and `nix-shell` wrapper for shells other than `bash`";
@@ -26,6 +37,4 @@ rustPlatform.buildRustPackage rec {
     license = [ lib.licenses.mit ];
     maintainers = with lib.maintainers; [ _9999years ];
   };
-
-  passthru.updateScript = nix-update-script { };
 }
```
