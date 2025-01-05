From: "sund3RRR" <evenquantity@gamil.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.ark: fix broken password protection
Date: Sun, 05 Jan 2025 19:17:51 +0000
Message-ID: <371224.patch.33492e6452d1@nixpkgs.nixlore.dev>
In-Reply-To: <371224@nixpkgs.nixlore.dev>
References: <371224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371224/commits/33492e6452d1634a6eacf85f67d54fba084a48a3
X-GitHub-Login: sund3RRR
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
