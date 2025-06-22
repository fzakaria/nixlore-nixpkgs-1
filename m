From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-25.05] signal-desktop.webrtc: use gn_2233 to unbreak
Date: Sun, 22 Jun 2025 18:38:28 +0000
Message-ID: <419048.rc2160427230@nixpkgs.nixlore.dev>
In-Reply-To: <419048.r2948271564@nixpkgs.nixlore.dev>
References: <419048@nixpkgs.nixlore.dev> <419048.r2948271564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419048#discussion_r2160427230
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gn_2233/package.nix b/pkgs/by-name/gn/gn_2233/package.nix

Please make this use `./generic.nix` and move it into `pkgs/by-name/gn/gn`. As otherwise this becomes an absolute nightmare to keep track of and also not entirely accurate (e.g. `revNum`).
And yes, what you did is closer to what `chromium` has been doing for years, but `chromium` does a lot of things that aren't particularly good:

```diff
diff --git a/pkgs/by-name/gn/gn/2233.nix b/pkgs/by-name/gn/gn/2233.nix
new file mode 100644
index 000000000000..330446152fb8
--- /dev/null
+++ b/pkgs/by-name/gn/gn/2233.nix
@@ -0,0 +1,10 @@
+{ callPackage, ... }@args:
+
+# Do not update this pinned version!
+# Update ./package.nix instead or init an entirely new version based on this.
+callPackage ./generic.nix args {
+  rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
+  revNum = "2233";
+  version = "2025-04-28";
+  sha256 = "sha256-+nKP2hBUKIqdNfDz1vGggXSdCuttOt0GwyGUQ3Z1ZHI=";
+}
diff --git a/pkgs/by-name/gn/gn/generic.nix b/pkgs/by-name/gn/gn/generic.nix
index ca28240fa705..2e89dbe95ed8 100644
--- a/pkgs/by-name/gn/gn/generic.nix
+++ b/pkgs/by-name/gn/gn/generic.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     inherit rev sha256;
   };
 
-  patches = [
+  patches = lib.optionals (lib.versionOlder revNum "2233") [
     (fetchpatch {
       name = "LFS64.patch";
       url = "https://gn.googlesource.com/gn/+/b5ff50936a726ff3c8d4dfe2a0ae120e6ce1350d%5E%21/?format=TEXT";
@@ -58,6 +58,9 @@ stdenv.mkDerivation {
   ];
 
   env.NIX_CFLAGS_COMPILE = "-Wno-error";
+  # Relax hardening as otherwise gn unstable 2024-06-06 and later fail with:
+  # cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
+  ${if (lib.versionAtLeast revNum "2233") then "hardeningDisable" else null} = [ "format" ];
 
   buildPhase = ''
     python build/gen.py --no-last-commit-position
diff --git a/pkgs/by-name/gn/gn_2233/package.nix b/pkgs/by-name/gn/gn_2233/package.nix
deleted file mode 100644
index 228ed1e82723..000000000000
--- a/pkgs/by-name/gn/gn_2233/package.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ gn, fetchgit }:
-gn.overrideAttrs (old: {
-  version = "2025-04-28";
-  src = fetchgit {
-    url = "https://gn.googlesource.com/gn";
-    rev = "85cc21e94af590a267c1c7a47020d9b420f8a033";
-    sha256 = "sha256-+nKP2hBUKIqdNfDz1vGggXSdCuttOt0GwyGUQ3Z1ZHI=";
-  };
-  patches = [ ];
-  hardeningDisable = [ "format" ];
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0439f3ba3a75..50cf1a6379a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7398,6 +7398,8 @@ with pkgs;
 
   m4 = gnum4;
 
+  gn_2233 = callPackage ../by-name/gn/gn/2233.nix { };
+
   gnumake = callPackage ../development/tools/build-managers/gnumake { };
   gradle-packages = import ../development/tools/build-managers/gradle {
     inherit
```
