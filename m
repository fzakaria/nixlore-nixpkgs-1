From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] eniga: use meta.badPlatforms over meta.broken
Date: Sun, 13 Oct 2024 05:01:25 +0000
Message-ID: <348192.patch.7055ea4ba264@nixpkgs.nixlore.dev>
In-Reply-To: <348192@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192/commits/7055ea4ba264a0d3ad647b612029b539e595ddac
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/enigma/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/enigma/package.nix b/pkgs/by-name/en/enigma/package.nix
index 256a65ed9425..f1352449e95d 100644
--- a/pkgs/by-name/en/enigma/package.nix
+++ b/pkgs/by-name/en/enigma/package.nix
@@ -40,7 +40,9 @@ stdenv.mkDerivation rec {
     mainProgram = "enigma";
     license = with licenses; [ gpl2Plus free ]; # source + bundles libs + art
     platforms = platforms.unix;
-    broken = stdenv.hostPlatform.isDarwin;
+    badPlatforms = [
+      { isDarwin = true; }
+    ];
     maintainers = with maintainers; [ iblech ];
     homepage = "https://www.nongnu.org/enigma/";
   };
