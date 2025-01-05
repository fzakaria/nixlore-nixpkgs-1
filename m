From: "sund3RRR" <evenquantity@gamil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] kdePackages.ark: fix broken password protection
Date: Sun, 05 Jan 2025 14:48:26 +0000
Message-ID: <371146.patch.01e82538e851@nixpkgs.nixlore.dev>
In-Reply-To: <371146@nixpkgs.nixlore.dev>
References: <371146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371146/commits/01e82538e85132f4868ee2311c0b3b2ad72da6e9
X-GitHub-Login: yechielw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/gear/ark/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/kde/gear/ark/default.nix b/pkgs/kde/gear/ark/default.nix
index 6127e723dd40..23c77e11ac02 100644
--- a/pkgs/kde/gear/ark/default.nix
+++ b/pkgs/kde/gear/ark/default.nix
@@ -8,7 +8,7 @@ mkKdeDerivation {
 
   extraBuildInputs = [
     libarchive
-    libzip
+    (libzip.override { withOpenssl = true; })
   ];
   meta.mainProgram = "ark";
 }
