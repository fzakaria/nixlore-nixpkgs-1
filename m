From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] woomer: restrict platform support to linux & freebsd
Date: Thu, 14 Nov 2024 03:38:52 +0000
Message-ID: <355811.patch.ae70d86f3225@nixpkgs.nixlore.dev>
In-Reply-To: <355811@nixpkgs.nixlore.dev>
References: <355811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355811/commits/ae70d86f32256da9ee557b1e5d2957f62187ec93
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/woomer/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/woomer/package.nix b/pkgs/by-name/wo/woomer/package.nix
index 5996731dfafb..520fddb96e7c 100644
--- a/pkgs/by-name/wo/woomer/package.nix
+++ b/pkgs/by-name/wo/woomer/package.nix
@@ -66,7 +66,13 @@ rustPlatform.buildRustPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "woomer";
-    inherit (wayland.meta) platforms;
+    # Not all platforms supported by Wayland are supported by the libraries
+    # used here
+    #
+    # "unresolved import `nix::sys::memfd`"
+    # https://github.com/waycrate/wayshot/blob/cb6bd68dbbe6ab70a5d8fe3bd04cc154f0631cd8/libwayshot/src/screencopy.rs#L11
+    # https://github.com/nix-rust/nix/blob/0e4353a368abfcedea4ebe4345cf7604bb61d238/src/sys/mod.rs#L40-L44
+    platforms = lib.platforms.linux ++ lib.platforms.freebsd;
     # TODO: Remove after upstream is no longer affected by
     # https://github.com/raylib-rs/raylib-rs/issues/74
     broken = stdenv.hostPlatform.isAarch64;
