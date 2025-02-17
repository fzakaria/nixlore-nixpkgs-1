From: "gale" <git@galewebsite.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slimevr: fix libappindicator patching
Date: Mon, 17 Feb 2025 06:11:44 +0000
Message-ID: <382752.patch.7ef4e646ebc0@nixpkgs.nixlore.dev>
In-Reply-To: <382752@nixpkgs.nixlore.dev>
References: <382752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382752/commits/7ef4e646ebc0a48a685a75274d2d9c156a0f604a
X-GitHub-Login: gale-explores
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slimevr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sl/slimevr/package.nix b/pkgs/by-name/sl/slimevr/package.nix
index 4b9590c14665..083938fb1756 100644
--- a/pkgs/by-name/sl/slimevr/package.nix
+++ b/pkgs/by-name/sl/slimevr/package.nix
@@ -91,7 +91,7 @@ rustPlatform.buildRustPackage rec {
     ''
     + lib.optionalString stdenv.hostPlatform.isLinux ''
       # Both libappindicator-rs and SlimeVR need to know where Nix's appindicator lib is.
-      pushd $cargoDepsCopy/libappindicator-sys
+      pushd $cargoDepsCopy/libappindicator-sys-*
       oldHash=$(sha256sum src/lib.rs | cut -d " " -f 1)
       substituteInPlace src/lib.rs \
         --replace-fail "libayatana-appindicator3.so.1" "${libayatana-appindicator}/lib/libayatana-appindicator3.so.1"
