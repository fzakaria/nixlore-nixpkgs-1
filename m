From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] console-setup: init at 1.234
Date: Sat, 01 Feb 2025 22:36:46 +0000
Message-ID: <375929.rc1938358100@nixpkgs.nixlore.dev>
In-Reply-To: <375929.rc1934519832@nixpkgs.nixlore.dev>
References: <375929@nixpkgs.nixlore.dev> <375929.rc1934519832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375929#discussion_r1938358100
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +}:
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "console-setup";
> +  version = "1.233";
> +
> +  # Git repo: https://salsa.debian.org/installer-team/console-setup.git
> +  # But it seems to be offline

Could this perhaps be a DNS issue on your side? With the following patch `console-setup.src` builds fine for me (however `console-setup` itself does not due to a different error)

```patch
diff --git a/pkgs/by-name/co/console-setup/package.nix b/pkgs/by-name/co/console-setup/package.nix
index f5bb250d5467..6c71ed13874f 100644
--- a/pkgs/by-name/co/console-setup/package.nix
+++ b/pkgs/by-name/co/console-setup/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  fetchzip,
+  fetchFromGitLab,
   perl,
   genericUpdater,
   writeShellScript,
@@ -11,11 +11,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "console-setup";
   version = "1.233";
 
-  # Git repo: https://salsa.debian.org/installer-team/console-setup.git
-  # But it seems to be offline
-  src = fetchzip {
-    url = "https://deb.debian.org/debian/pool/main/c/console-setup/console-setup_${finalAttrs.version}.tar.xz";
-    hash = "sha256-r0QJs97cTPyOcRbMKDawfQnqFNS7wq5gJBLAg+aipDk=";
+  src = fetchFromGitLab {
+    domain = "salsa.debian.org";
+    owner = "installer-team";
+    repo = "console-setup";
+    tag = finalAttrs.version;
+    hash = "sha256-/qY9APfGu2JKdlsdoOxo+kjK9DEcCXJU3Df28t9vzxM=";
   };
 
   buildInputs = [ perl ];
```
