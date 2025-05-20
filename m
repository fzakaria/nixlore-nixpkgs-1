From: "Frederic Ruget" <fred@atlant.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] base91: Fix the build on MacOS
Date: Tue, 20 May 2025 23:07:31 +0000
Message-ID: <409224.patch.b23096aeb402@nixpkgs.nixlore.dev>
In-Reply-To: <409224@nixpkgs.nixlore.dev>
References: <409224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409224/commits/b23096aeb402c1dad719b69aceb6c1744f6569b5
X-GitHub-Login: douzebis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/base91/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/base91/package.nix b/pkgs/by-name/ba/base91/package.nix
index fce0ceb29b60..7acf2197edf8 100644
--- a/pkgs/by-name/ba/base91/package.nix
+++ b/pkgs/by-name/ba/base91/package.nix
@@ -16,6 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   makeFlags = [
+    "CC=cc"
     "-C"
     "src"
     "all"
