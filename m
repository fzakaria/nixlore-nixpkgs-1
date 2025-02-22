From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koto: use finalAttrs pattern
Date: Sat, 22 Feb 2025 10:40:49 +0000
Message-ID: <384204.patch.3a989201fe10@nixpkgs.nixlore.dev>
In-Reply-To: <384204@nixpkgs.nixlore.dev>
References: <384204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384204/commits/3a989201fe1065cfec6c6c1be003f5d68b355b90
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koto/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ko/koto/package.nix b/pkgs/by-name/ko/koto/package.nix
index 2708409d2dec..c86b0b9d1cc5 100644
--- a/pkgs/by-name/ko/koto/package.nix
+++ b/pkgs/by-name/ko/koto/package.nix
@@ -7,14 +7,14 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "koto";
   version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "koto-lang";
     repo = "koto";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-T8SjNeoTANAcT+uAdgzBRMK0LbC038cpKFoCFHgsp8k=";
   };
 
@@ -36,9 +36,9 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Simple, expressive, embeddable programming language";
     homepage = "https://github.com/koto-lang/koto";
-    changelog = "https://github.com/koto-lang/koto/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/koto-lang/koto/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
     mainProgram = "koto";
   };
-}
+})
