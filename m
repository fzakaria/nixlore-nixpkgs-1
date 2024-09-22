From: "mksafavi" <mksafavi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: fixed "/etc/NIXOS" bind failing
Date: Sun, 22 Sep 2024 17:59:23 +0000
Message-ID: <343772.patch.23f8ab036c65@nixpkgs.nixlore.dev>
In-Reply-To: <343772@nixpkgs.nixlore.dev>
References: <343772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343772/commits/23f8ab036c6553e7cc8ec31e88717c56baec4b3e
X-GitHub-Login: mksafavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/fhsenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 85f3bf1abfac..1c92bb261765 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -299,7 +299,7 @@ in buildFHSEnv rec {
   '' + args.extraPreBwrapCmds or "";
 
   extraBwrapArgs = [
-    "--bind /etc/NIXOS /etc/NIXOS" # required 32bit driver check in runScript
+    "--bind-try /etc/NIXOS /etc/NIXOS" # required 32bit driver check in runScript
     "--bind-try /tmp/dumps /tmp/dumps"
   ] ++ args.extraBwrapArgs or [];
 
