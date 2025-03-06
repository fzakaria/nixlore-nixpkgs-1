From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ukmm: simplify link flags with NIX_LDFLAGS
Date: Thu, 06 Mar 2025 19:23:25 +0000
Message-ID: <387691.patch.af29d35b02f8@nixpkgs.nixlore.dev>
In-Reply-To: <387691@nixpkgs.nixlore.dev>
References: <387691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387691/commits/af29d35b02f869437d66ecbf81e43d66a50901d7
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uk/ukmm/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/uk/ukmm/package.nix b/pkgs/by-name/uk/ukmm/package.nix
index b6b69f3cd4e8..8cc1d0295598 100644
--- a/pkgs/by-name/uk/ukmm/package.nix
+++ b/pkgs/by-name/uk/ukmm/package.nix
@@ -48,12 +48,13 @@ rustPlatform.buildRustPackage rec {
   # Force linking to libEGL, which is always dlopen()ed, and to
   # libwayland-client & libxkbcommon, which is dlopen()ed based on the
   # winit backend.
-  RUSTFLAGS = map (a: "-C link-arg=${a}") [
-    "-Wl,--push-state,--no-as-needed"
+  NIX_LDFLAGS = [
+    "--push-state"
+    "--no-as-needed"
     "-lEGL"
     "-lwayland-client"
     "-lxkbcommon"
-    "-Wl,--pop-state"
+    "--pop-state"
   ];
 
   cargoTestFlags = [
