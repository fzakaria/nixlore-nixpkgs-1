From: "Marco Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-plugin-pijul: 0.1.4 -> 0.1.5
Date: Thu, 28 Nov 2024 23:15:04 +0000
Message-ID: <360005.patch.6399331a255e@nixpkgs.nixlore.dev>
In-Reply-To: <360005@nixpkgs.nixlore.dev>
References: <360005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360005/commits/6399331a255eb944c1c77e071bb5230418390682
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nix-plugin-pijul/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
index f9089715de31..34241da25652 100644
--- a/pkgs/by-name/ni/nix-plugin-pijul/package.nix
+++ b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
@@ -14,14 +14,14 @@
   nixOverride ? null,
   nix-plugin-pijul,
 }:
-let nix = if nixOverride != null then nixOverride else nixVersions.nix_2_18;
+let nix = if nixOverride != null then nixOverride else nixVersions.nix_2_24;
 in stdenv.mkDerivation (finalAttrs: {
   pname = "nix-plugin-pijul";
-  version = "0.1.4";
+  version = "0.1.5";
 
   src = fetchzip {
     url = "https://dblsaiko.net/pub/nix-plugin-pijul/nix-plugin-pijul-${finalAttrs.version}.tar.gz";
-    hash = "sha256-X25tFqcAgNWmkMxbfXGx8KJ25BV6sFWAQM9NvjQeSmQ=";
+    hash = "sha256-1BJZ0lv7XDgT/AiXmJ2Z5Jn0tEa1Yerp9YYcjVCHqoI=";
   };
 
   nativeBuildInputs = [
@@ -73,7 +73,7 @@ in stdenv.mkDerivation (finalAttrs: {
     stable = localRepoCheck nixVersions.stable;
     latest = localRepoCheck nixVersions.latest;
     git = localRepoCheck nixVersions.git;
-    nix_2_18 = localRepoCheck nixVersions.nix_2_18;
+    nix_2_24 = localRepoCheck nixVersions.nix_2_24;
   };
 
   meta = {
