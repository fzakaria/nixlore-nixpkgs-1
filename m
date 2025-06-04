From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] evil-helix: use lambda instead of rec attrs
Date: Wed, 04 Jun 2025 10:30:30 +0000
Message-ID: <413862.patch.6c9c7342a839@nixpkgs.nixlore.dev>
In-Reply-To: <413862@nixpkgs.nixlore.dev>
References: <413862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413862/commits/6c9c7342a8394d120fad1b43a55899a23d2d0a85
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/evil-helix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ev/evil-helix/package.nix b/pkgs/by-name/ev/evil-helix/package.nix
index 4bef9ecc3d47..074219d0c704 100644
--- a/pkgs/by-name/ev/evil-helix/package.nix
+++ b/pkgs/by-name/ev/evil-helix/package.nix
@@ -7,14 +7,14 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (final: {
   pname = "evil-helix";
   version = "20250601";
 
   src = fetchFromGitHub {
     owner = "usagi-flow";
     repo = "evil-helix";
-    rev = "release-${version}";
+    tag = "release-${final.version}";
     hash = "sha256-bsl9ltPXEhkcnnHFAXQMyBCh1qd+UBV0XK2EcJOe+eg=";
   };
 
@@ -50,4 +50,4 @@ rustPlatform.buildRustPackage rec {
     mainProgram = "hx";
     maintainers = with lib.maintainers; [ thiagokokada ];
   };
-}
+})
