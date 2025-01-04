From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piston-cli: fix darwin build
Date: Sat, 04 Jan 2025 15:57:05 +0000
Message-ID: <370883.patch.eb811bf8ce85@nixpkgs.nixlore.dev>
In-Reply-To: <370883@nixpkgs.nixlore.dev>
References: <370883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370883/commits/eb811bf8ce858923204a510fb13d90b98778fdf2
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piston-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/piston-cli/package.nix b/pkgs/by-name/pi/piston-cli/package.nix
index f5ac2cf200b6..d09e4dd25d86 100644
--- a/pkgs/by-name/pi/piston-cli/package.nix
+++ b/pkgs/by-name/pi/piston-cli/package.nix
@@ -39,10 +39,10 @@ python3Packages.buildPythonApplication rec {
   ];
 
   meta = with lib; {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Piston api tool";
     homepage = "https://github.com/Shivansh-007/piston-cli";
     license = licenses.mit;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ ethancedwards8 ];
     mainProgram = "piston";
   };
