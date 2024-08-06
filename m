From: "Nydragon" <contact@ccnlc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] walker: add update script
Date: Tue, 06 Aug 2024 15:10:00 +0000
Message-ID: <332741.patch.ae4575d27bd7@nixpkgs.nixlore.dev>
In-Reply-To: <332741@nixpkgs.nixlore.dev>
References: <332741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332741/commits/ae4575d27bd7f82758f734d78a2b9baba4aa9292
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/walker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/wa/walker/package.nix b/pkgs/by-name/wa/walker/package.nix
index 982050ed10fc..15c79de084f4 100644
--- a/pkgs/by-name/wa/walker/package.nix
+++ b/pkgs/by-name/wa/walker/package.nix
@@ -7,6 +7,7 @@
   wrapGAppsHook4,
   gtk4,
   gtk4-layer-shell,
+  nix-update-script,
 }:
 
 buildGoModule rec {
@@ -23,6 +24,8 @@ buildGoModule rec {
   vendorHash = "sha256-2t6WXQ5XoDtnlhzc96KeJ2cx+8sVS1oy2z3tsIRGq1Y=";
   subPackages = [ "cmd/walker.go" ];
 
+  passthru.updateScript = nix-update-script { };
+
   nativeBuildInputs = [
     pkg-config
     gobject-introspection
