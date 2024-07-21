From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] ngrok: strip on non-darwin systems
Date: Sun, 21 Jul 2024 12:29:51 +0000
Message-ID: <328897.patch.e1215123444a@nixpkgs.nixlore.dev>
In-Reply-To: <328897@nixpkgs.nixlore.dev>
References: <328897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328897/commits/e1215123444a08cd4f244f108e5eec3d168585f3
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngrok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/ngrok/package.nix b/pkgs/by-name/ng/ngrok/package.nix
index f367148a3eac..daf9da5c8f2f 100644
--- a/pkgs/by-name/ng/ngrok/package.nix
+++ b/pkgs/by-name/ng/ngrok/package.nix
@@ -57,8 +57,8 @@ stdenv.mkDerivation {
 
   passthru.updateScript = ./update.sh;
 
-  # Stripping causes SEGFAULT on x86_64-darwin
-  dontStrip = true;
+  # Stripping causes SEGFAULT on darwin
+  dontStrip = stdenv.isDarwin;
 
   meta = {
     description = "Allows you to expose a web server running on your local machine to the internet";
