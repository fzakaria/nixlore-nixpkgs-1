From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] haskellPackages.digest: override claim that zlib is in base system
Date: Sun, 21 Jul 2024 00:41:17 +0000
Message-ID: <328785.patch.527f8d1e5a2c@nixpkgs.nixlore.dev>
In-Reply-To: <328785@nixpkgs.nixlore.dev>
References: <328785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328785/commits/527f8d1e5a2ca172bea45698a4b8fc3529d2fb56
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1419ab9f5ed6..ffe0b4f30eb8 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1147,6 +1147,14 @@ self: super: {
   digestive-functors-blaze = doJailbreak super.digestive-functors-blaze;
   digestive-functors = doJailbreak super.digestive-functors;
 
+  # https://github.com/TeofilC/digest/pull/13
+  # this patch is nixpkgs specific, since we have no "base system"
+  digest = super.digest.overrideAttrs {
+    postPatch = ''
+      sed -E -i -e 's/ && !os\(freebsd\)//' digest.cabal
+    '';
+  };
+
   # Wrap the generated binaries to include their run-time dependencies in
   # $PATH. Also, cryptol needs a version of sbl that's newer than what we have
   # in LTS-13.x.
