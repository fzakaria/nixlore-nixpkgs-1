From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ghostty: add nixosTests.allTerminfo to passthru.tests
Date: Sat, 28 Dec 2024 05:52:46 +0000
Message-ID: <368726.patch.cddaf446440b@nixpkgs.nixlore.dev>
In-Reply-To: <368726@nixpkgs.nixlore.dev>
References: <368726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368726/commits/cddaf446440be24e78cb85bf74448a46fec1f00f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghostty/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghostty/package.nix b/pkgs/by-name/gh/ghostty/package.nix
index 83b7ca2cf1c1..8050f9427e42 100644
--- a/pkgs/by-name/gh/ghostty/package.nix
+++ b/pkgs/by-name/gh/ghostty/package.nix
@@ -131,6 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests = lib.optionalAttrs stdenv.hostPlatform.isLinux {
+      inherit (nixosTests) allTerminfo;
       nixos = nixosTests.terminal-emulators.ghostty;
     };
   };
