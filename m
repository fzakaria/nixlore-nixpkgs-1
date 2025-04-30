From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] nix: fix system/user registries
Date: Wed, 30 Apr 2025 22:10:05 +0000
Message-ID: <403162.patch.113fb8351079@nixpkgs.nixlore.dev>
In-Reply-To: <403162@nixpkgs.nixlore.dev>
References: <403162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403162/commits/113fb835107966711a33b36935195c6e84a66d06
X-GitHub-Login: phicyclist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix |  4 ++
 ...ignore-system-user-registries-during.patch | 51 +++++++++++++++++++
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix/patches/0001-Revert-Actually-ignore-system-user-registries-during.patch

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index df03e5619171..71ba5a86febe 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -244,6 +244,10 @@ lib.makeExtensible (
         version = "2.28.2";
         hash = "sha256-yl+hlZ/VFHIZwPIDEs4ysOYgprW4VEORfSyvScF7Cwg=";
         self_attribute_name = "nix_2_28";
+        patches = [
+          # fixes user/system registries regression: https://github.com/NixOS/nix/issues/13050
+          ./patches/0001-Revert-Actually-ignore-system-user-registries-during.patch
+        ];
       };
 
       nixComponents_git = nixDependencies.callPackage ./modular/packages.nix rec {
diff --git a/pkgs/tools/package-management/nix/patches/0001-Revert-Actually-ignore-system-user-registries-during.patch b/pkgs/tools/package-management/nix/patches/0001-Revert-Actually-ignore-system-user-registries-during.patch
new file mode 100644
index 000000000000..c38cbb3a8011
--- /dev/null
+++ b/pkgs/tools/package-management/nix/patches/0001-Revert-Actually-ignore-system-user-registries-during.patch
@@ -0,0 +1,51 @@
+From 8df4f5db3c71046f5deaeb913e5ec0d16f70b5a2 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
+Date: Thu, 24 Apr 2025 14:17:18 +0200
+Subject: [PATCH] Revert "Actually ignore system/user registries during
+ locking"
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+This reverts commit a08477975d90dc0d2c9f89d2a417bedb5b266931.
+
+Signed-off-by: Jörg Thalheim <joerg@thalheim.io>
+---
+ src/libflake/flake/flakeref.cc    | 2 +-
+ tests/functional/flakes/flakes.sh | 7 -------
+ 2 files changed, 1 insertion(+), 8 deletions(-)
+
+diff --git a/src/libflake/flake/flakeref.cc b/src/libflake/flake/flakeref.cc
+index 1580c2846..6e95eb767 100644
+--- a/src/libflake/flake/flakeref.cc
++++ b/src/libflake/flake/flakeref.cc
+@@ -39,7 +39,7 @@ FlakeRef FlakeRef::resolve(
+     ref<Store> store,
+     const fetchers::RegistryFilter & filter) const
+ {
+-    auto [input2, extraAttrs] = lookupInRegistries(store, input, filter);
++    auto [input2, extraAttrs] = lookupInRegistries(store, input);
+     return FlakeRef(std::move(input2), fetchers::maybeGetStrAttr(extraAttrs, "dir").value_or(subdir));
+ }
+ 
+diff --git a/tests/functional/flakes/flakes.sh b/tests/functional/flakes/flakes.sh
+index b67a0964a..d8c9f254d 100755
+--- a/tests/functional/flakes/flakes.sh
++++ b/tests/functional/flakes/flakes.sh
+@@ -220,13 +220,6 @@ nix store gc
+ nix registry list --flake-registry "file://$registry" --refresh | grepQuiet flake3
+ mv "$registry.tmp" "$registry"
+ 
+-# Ensure that locking ignores the user registry.
+-mkdir -p "$TEST_HOME/.config/nix"
+-ln -sfn "$registry" "$TEST_HOME/.config/nix/registry.json"
+-nix flake metadata flake1
+-expectStderr 1 nix flake update --flake-registry '' --flake "$flake3Dir" | grepQuiet "cannot find flake 'flake:flake1' in the flake registries"
+-rm "$TEST_HOME/.config/nix/registry.json"
+-
+ # Test whether flakes are registered as GC roots for offline use.
+ # FIXME: use tarballs rather than git.
+ rm -rf "$TEST_HOME/.cache"
+-- 
+2.49.0
+
