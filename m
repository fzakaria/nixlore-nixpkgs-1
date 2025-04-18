From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] gleam: add version check hook
Date: Fri, 18 Apr 2025 02:32:22 +0000
Message-ID: <399635.patch.e5be0e55e08f@nixpkgs.nixlore.dev>
In-Reply-To: <399635@nixpkgs.nixlore.dev>
References: <399635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399635/commits/e5be0e55e08f4a190d5f0b484ae10d76ad98ff86
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/gleam/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gl/gleam/package.nix b/pkgs/by-name/gl/gleam/package.nix
index ac36956fd916..e1f12e9220f2 100644
--- a/pkgs/by-name/gl/gleam/package.nix
+++ b/pkgs/by-name/gl/gleam/package.nix
@@ -9,6 +9,7 @@
   nodejs,
   bun,
   deno,
+  versionCheckHook,
   nix-update-script,
 }:
 
@@ -41,6 +42,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=tests::echo::echo_dict"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = {
