From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] lanzaboote-uefi-stub: address review comments
Date: Sat, 02 Nov 2024 04:01:35 +0000
Message-ID: <353052.patch.ba72a7478e75@nixpkgs.nixlore.dev>
In-Reply-To: <353052@nixpkgs.nixlore.dev>
References: <353052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353052/commits/ba72a7478e7520e74510b36346162544b5d754fa
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/uefi/lanzaboote-stub/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
index 1abb7f56f669..6d9ac13cc527 100644
--- a/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
+++ b/pkgs/os-specific/uefi/lanzaboote-stub/default.nix
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/nix-community/lanzaboote";
     license = licenses.gpl3Only;
     mainProgram = "lanzaboote_stub.efi";
-    platforms = [ "x86_64-uefi" "i686-uefi" "aarch64-uefi" ];
+    hydraPlatforms = [ lib.systems.inspect.platformPatterns.isUefi ];
     # i686: Builtins errors
-    # aarch64: compile fine but...
-    broken = stdenv.isi686 || stdenv.isAarch64;
+    # aarch64: compile fine but unable to test on real hardware
+    broken = with stdenv.hostPlatform; isi686 || isAarch64;
     maintainers = with maintainers; [ raitobezarius nikstur blitz ];
   };
 }
