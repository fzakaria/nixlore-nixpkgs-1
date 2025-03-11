From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] distrobox-tui: 0.1.0 -> 0.2.0
Date: Tue, 11 Mar 2025 14:46:31 +0000
Message-ID: <388996.patch.87e10ad57cde@nixpkgs.nixlore.dev>
In-Reply-To: <388996@nixpkgs.nixlore.dev>
References: <388996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388996/commits/87e10ad57cdeede51c2562caec70ed54d40b1669
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/di/distrobox-tui/package.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/di/distrobox-tui/package.nix b/pkgs/by-name/di/distrobox-tui/package.nix
index 858bcea643f8..e61cd34e9fd5 100644
--- a/pkgs/by-name/di/distrobox-tui/package.nix
+++ b/pkgs/by-name/di/distrobox-tui/package.nix
@@ -6,25 +6,27 @@
 
 buildGoModule rec {
   pname = "distrobox-tui";
-  version = "0.1.0";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "phanirithvij";
     repo = "distrobox-tui";
     rev = "v${version}";
-    hash = "sha256-J5stvhUNaU9YMczE56vC5bw2g67zsdVWiCi8k6KV/pU=";
+    hash = "sha256-uOeJ9f2yXszGUYTxMLwvXCRkmT9Uo7mkZVhpf5HVhbg=";
   };
 
-  vendorHash = "sha256-F7X3FBM/F0uPxbM3en0sk9a58O/meKnVsASgIlL7FCo=";
+  vendorHash = "sha256-y64KqlJsZ8aVK7oBcduEC8VvbutoRC15LMUeZdokPfY=";
 
   ldflags = [ "-s" ];
 
-  meta = with lib; {
-    description = "A TUI for DistroBox";
+  meta = {
     changelog = "https://github.com/phanirithvij/distrobox-tui/releases/tag/v${version}";
+    description = "A TUI for DistroBox";
     homepage = "https://github.com/phanirithvij/distrobox-tui";
-    license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ phanirithvij ];
+    license = lib.licenses.gpl3Plus;
     mainProgram = "distrobox-tui";
+    maintainers = with lib.maintainers; [ phanirithvij ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.fromSource ];
   };
 }
