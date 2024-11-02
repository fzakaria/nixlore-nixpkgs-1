From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] lanzaboote-uefi-stub: init at 0.3.0
Date: Sat, 02 Nov 2024 04:01:34 +0000
Message-ID: <353052.patch.63351574ad75@nixpkgs.nixlore.dev>
In-Reply-To: <353052@nixpkgs.nixlore.dev>
References: <353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353052/commits/63351574ad75787f94ff80e1e72954aa686a68cc
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../uefi/lanzaboote-stub/default.nix          | 35 +++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/os-specific/uefi/lanzaboote-stub/default.nix

diff --git a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
new file mode 100644
index 000000000000..1abb7f56f669
--- /dev/null
+++ b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, rustPlatform, lib, fetchFromGitHub }:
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
+  hardeningDisable = [ "relro" "bindnow" ];
+
+  meta = with lib; {
+    description = "Lanzaboote UEFI stub for SecureBoot enablement on NixOS systems";
+    homepage = "https://github.com/nix-community/lanzaboote";
+    license = licenses.gpl3Only;
+    mainProgram = "lanzaboote_stub.efi";
+    platforms = [ "x86_64-uefi" "i686-uefi" "aarch64-uefi" ];
+    # i686: Builtins errors
+    # aarch64: compile fine but...
+    broken = stdenv.isi686 || stdenv.isAarch64;
+    maintainers = with maintainers; [ raitobezarius nikstur blitz ];
+  };
+}
