From: "squat" <lserven@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pamtester: refactor enable on Darwin
Date: Thu, 05 Jun 2025 22:50:47 +0000
Message-ID: <414364.patch.ec91045f9596@nixpkgs.nixlore.dev>
In-Reply-To: <414364@nixpkgs.nixlore.dev>
References: <414364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414364/commits/ec91045f959682707fd4e33974613df87230b06e
X-GitHub-Login: squat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to be able to test PAM service modules on Darwin
systems. This commit enables pamtester on Darwin. I think the only
reason this wasn't already enabled is purely historical.
There is a viable PAM package for Darwin, namely OpenPAM and the
upstream docs for pamtester mention Darwin.
Building on my nix-darwin system works and the binary works as expected.

Signed-off-by: squat <lserven@gmail.com>
---
 pkgs/by-name/pa/pamtester/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/pamtester/package.nix b/pkgs/by-name/pa/pamtester/package.nix
index 42a716524925..294ef8fb5f3d 100644
--- a/pkgs/by-name/pa/pamtester/package.nix
+++ b/pkgs/by-name/pa/pamtester/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     mainProgram = "pamtester";
     homepage = "https://pamtester.sourceforge.net/";
     license = licenses.bsd3;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ abbradar ];
   };
 }
