From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] lanzaboote-uefi-stub: move to pkgs/by-name
Date: Sat, 02 Nov 2024 04:01:37 +0000
Message-ID: <353052.patch.ebe0c5971bf5@nixpkgs.nixlore.dev>
In-Reply-To: <353052@nixpkgs.nixlore.dev>
References: <353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353052/commits/ebe0c5971bf50f938eb4cb438cdd001579be7a62
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../la/lanzaboote-uefi-stub/package.nix       | 47 +++++++++++++++++++
 .../uefi/lanzaboote-stub/default.nix          | 47 -------------------
 2 files changed, 47 insertions(+), 47 deletions(-)
 create mode 100644 pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
 delete mode 100644 pkgs/os-specific/uefi/lanzaboote-stub/default.nix

diff --git a/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
new file mode 100644
index 000000000000..83d4a61db84e
--- /dev/null
+++ b/pkgs/by-name/la/lanzaboote-uefi-stub/package.nix
@@ -0,0 +1,47 @@
+{
+  stdenv,
+  rustPlatform,
+  lib,
+  fetchFromGitHub,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "lanzaboote-stub";
+  version = "0.3.0";
+
+  src = fetchFromGitHub {
+    owner = "nix-community";
+    repo = "lanzaboote";
+    rev = "v${version}";
+    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
+  };
+
+  sourceRoot = "source/rust/stub";
+  cargoHash = "sha256-FlnheCgowYsEHcFMn6k8ESxDuggbO4tNdQlOjUIj7oE=";
+
+  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
+  # -flavor link which will break the whole command-line processing for the ld.lld linker.
+  RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}lld-link -Clinker-flavor=lld-link";
+  # Does not support MSVC style options yet (?).
+  auditable = false;
+  hardeningDisable = [
+    "relro"
+    "bindnow"
+  ];
+
+  meta = with lib; {
+    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
+    homepage = "https://github.com/nix-community/lanzaboote";
+    license = licenses.gpl3Only;
+    mainProgram = "lanzaboote_stub.efi";
+    hydraPlatforms = [ lib.systems.inspect.platformPatterns.isUefi ];
+    # i686: Builtins errors
+    # aarch64: compile fine but unable to test on real hardware
+    broken = with stdenv.hostPlatform; isi686 || isAarch64;
+    maintainers = with maintainers; [
+      raitobezarius
+      nikstur
+      blitz
+    ];
+  };
+}
diff --git a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
deleted file mode 100644
index 83d4a61db84e..000000000000
--- a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  stdenv,
-  rustPlatform,
-  lib,
-  fetchFromGitHub,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "lanzaboote-stub";
-  version = "0.3.0";
-
-  src = fetchFromGitHub {
-    owner = "nix-community";
-    repo = "lanzaboote";
-    rev = "v${version}";
-    hash = "sha256-Fb5TeRTdvUlo/5Yi2d+FC8a6KoRLk2h1VE0/peMhWPs=";
-  };
-
-  sourceRoot = "source/rust/stub";
-  cargoHash = "sha256-FlnheCgowYsEHcFMn6k8ESxDuggbO4tNdQlOjUIj7oE=";
-
-  # Necessary because our `cc-wrapper` doesn't understand MSVC link options.
-  # -flavor link which will break the whole command-line processing for the ld.lld linker.
-  RUSTFLAGS = "-Clinker=${stdenv.cc.bintools}/bin/${stdenv.cc.targetPrefix}lld-link -Clinker-flavor=lld-link";
-  # Does not support MSVC style options yet (?).
-  auditable = false;
-  hardeningDisable = [
-    "relro"
-    "bindnow"
-  ];
-
-  meta = with lib; {
-    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
-    homepage = "https://github.com/nix-community/lanzaboote";
-    license = licenses.gpl3Only;
-    mainProgram = "lanzaboote_stub.efi";
-    hydraPlatforms = [ lib.systems.inspect.platformPatterns.isUefi ];
-    # i686: Builtins errors
-    # aarch64: compile fine but unable to test on real hardware
-    broken = with stdenv.hostPlatform; isi686 || isAarch64;
-    maintainers = with maintainers; [
-      raitobezarius
-      nikstur
-      blitz
-    ];
-  };
-}
