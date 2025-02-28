From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rasdaemon: 0.8.0 -> 0.8.2
Date: Fri, 28 Feb 2025 06:31:57 +0000
Message-ID: <369375.rc1974877727@nixpkgs.nixlore.dev>
In-Reply-To: <369375.rc1957511172@nixpkgs.nixlore.dev>
References: <369375@nixpkgs.nixlore.dev> <369375.rc1957511172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369375#discussion_r1974877727
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
> @@ -1,65 +1,82 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-BX3kc629FOh5cnD6Sa/69wKdhmhT3Rpz5ZvhnD4MclQ=";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
>    };
>  
>    patches = [
> +    # these 3 patches fix nixosTests.rasdaemon for v0.8.2

It takes almost five minutes but the test does eventually pass:

```diff
diff --git a/nixos/tests/rasdaemon.nix b/nixos/tests/rasdaemon.nix
index 7eeb8b0aa6a1..c7b147a1ca52 100644
--- a/nixos/tests/rasdaemon.nix
+++ b/nixos/tests/rasdaemon.nix
@@ -29,7 +29,7 @@ import ./make-test-python.nix (
       machine.wait_for_unit("multi-user.target")
       # confirm rasdaemon is running and has a valid database
       # some disk errors detected in qemu for some reason ¯\_(ツ)_/¯
-      machine.succeed("ras-mc-ctl --errors | tee /dev/stderr | grep -q 'No .* errors.'")
+      machine.wait_until_succeeds("ras-mc-ctl --errors | tee /dev/stderr | grep -q 'No .* errors.'")
       # confirm the supplied labels text made it into the system
       machine.succeed("grep -q 'vendor: none' /etc/ras/dimm_labels.d/labels >&2")
       machine.shutdown()
diff --git a/pkgs/by-name/ra/rasdaemon/package.nix b/pkgs/by-name/ra/rasdaemon/package.nix
index b8376b1bf0df..27f80748b727 100644
--- a/pkgs/by-name/ra/rasdaemon/package.nix
+++ b/pkgs/by-name/ra/rasdaemon/package.nix
@@ -1,7 +1,6 @@
 {
   autoreconfHook,
   fetchFromGitHub,
-  fetchpatch,
   lib,
   libtraceevent,
   nix-update-script,
@@ -26,31 +25,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-veaqAbSJvoUzkn1OLYY3t3y9Bh8dzuenpLGO2yz/yaM=";
   };
 
-  patches = [
-    # these 3 patches fix nixosTests.rasdaemon for v0.8.2
-    # see https://github.com/NixOS/nixpkgs/pull/369375 for the investigation
-    (fetchpatch {
-      name = "revert eafd51d859a91fcee4509dd7abab3c449b4830ab";
-      url = "https://github.com/mchehab/rasdaemon/commit/eafd51d859a91fcee4509dd7abab3c449b4830ab.patch";
-      hash = "sha256-mwtl3QWqALgiQSo6h8DGTQEdurCNNSWQ3rKtTvgRAH4=";
-      includes = [ "ras-events.c" ];
-      revert = true;
-    })
-    (fetchpatch {
-      name = "revert dc1233045d023708047320bf722b1f52fd797c58";
-      url = "https://github.com/mchehab/rasdaemon/commit/dc1233045d023708047320bf722b1f52fd797c58.patch";
-      hash = "sha256-K2PCgtF+/zS5JO/uxBTDbJY9Rol8j/nJ2TwPgJCtc68=";
-      includes = [ "ras-events.c" ];
-      revert = true;
-    })
-    (fetchpatch {
-      name = "revert d22ed5ef1880f81cafe0b18fe4c121da4ea4950f";
-      url = "https://github.com/mchehab/rasdaemon/commit/d22ed5ef1880f81cafe0b18fe4c121da4ea4950f.patch";
-      hash = "sha256-5x51fyGWluYok+0UYUEYiBpTi5kaSO3J/fh2AzZozTc=";
-      revert = true;
-    })
-  ];
-
   strictDeps = true;
 
   enableParallelBuilding = true;

```
