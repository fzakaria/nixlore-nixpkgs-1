From: "Mikael Voss" <mvs@nyantec.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cloak: remove use of with lib;
Date: Tue, 11 Feb 2025 16:06:17 +0000
Message-ID: <381212.patch.6463fe689aff@nixpkgs.nixlore.dev>
In-Reply-To: <381212@nixpkgs.nixlore.dev>
References: <381212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381212/commits/6463fe689afffabfda4a27b29fac458cb4aa63b8
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloak/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/cloak/package.nix b/pkgs/by-name/cl/cloak/package.nix
index 0135ea0c42e5..af7b2f634108 100644
--- a/pkgs/by-name/cl/cloak/package.nix
+++ b/pkgs/by-name/cl/cloak/package.nix
@@ -21,11 +21,11 @@ rustPlatform.buildRustPackage rec {
 
   passthru.updateScript = nix-update-script { };
 
-  meta = with lib; {
+  meta = {
     homepage = "https://github.com/evansmurithi/cloak";
     description = "Command-line OTP authenticator application";
-    license = licenses.mit;
-    maintainers = with maintainers; [ mvs ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mvs ];
     mainProgram = "cloak";
   };
 }
