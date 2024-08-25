From: "Builditluc" <git@builditluc.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] youki: add systemd build flag
Date: Sun, 25 Aug 2024 21:13:19 +0000
Message-ID: <337340.patch.95fe499c1dd6@nixpkgs.nixlore.dev>
In-Reply-To: <337340@nixpkgs.nixlore.dev>
References: <337340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337340/commits/95fe499c1dd6f74a0632ab6dfe9feaa5e79664a5
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Builditluc <git@builditluc.eu>
---
 pkgs/by-name/yo/youki/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/yo/youki/package.nix b/pkgs/by-name/yo/youki/package.nix
index b8b66f96f507..1117098180de 100644
--- a/pkgs/by-name/yo/youki/package.nix
+++ b/pkgs/by-name/yo/youki/package.nix
@@ -44,7 +44,10 @@ rustPlatform.buildRustPackage rec {
   cargoBuildFlags = [
     "-p"
     "youki"
+    "--features"
+    "systemd"
   ];
+
   cargoTestFlags = [
     "-p"
     "youki"
