From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nvrh: 0.1.15 -> 0.1.17
Date: Thu, 10 Jul 2025 08:26:22 +0000
Message-ID: <423983.patch.f881e38b1d2b@nixpkgs.nixlore.dev>
In-Reply-To: <423983@nixpkgs.nixlore.dev>
References: <423983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423983/commits/f881e38b1d2b7791f4f76ee3ed14b2105efb5ed4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvrh/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/nv/nvrh/package.nix b/pkgs/by-name/nv/nvrh/package.nix
index fd964d0f4af7..b30d4631de2c 100644
--- a/pkgs/by-name/nv/nvrh/package.nix
+++ b/pkgs/by-name/nv/nvrh/package.nix
@@ -6,15 +6,15 @@
   nix-update-script,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "nvrh";
-  version = "0.1.15";
+  version = "0.1.17";
 
   src = fetchFromGitHub {
     owner = "mikew";
     repo = "nvrh";
-    tag = "v${version}";
-    hash = "sha256-FLlSS/ZgoGT4SyBG/sKdrN3eBSJdT0qFeGl01y4P/So=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-5LkDbLKz4phSOsKqdzC/tMHqdXy+c5chBsXwWso/Wsk=";
   };
 
   postPatch = ''
@@ -50,9 +50,9 @@ buildGoModule rec {
   meta = {
     description = "Aims to be similar to VSCode Remote, but for Neovim";
     homepage = "https://github.com/mikew/nvrh";
-    changelog = "https://github.com/mikew/nvrh/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/mikew/nvrh/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ GaetanLepage ];
     mainProgram = "nvrh";
   };
-}
+})
