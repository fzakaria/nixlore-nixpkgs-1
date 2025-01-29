From: "Conroy Cheers" <conroy@corncheese.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: only use zerocallusedregs on gcc11+ x86_64, aarch64
Date: Wed, 29 Jan 2025 04:21:20 +0000
Message-ID: <377690.patch.90c37d31cb12@nixpkgs.nixlore.dev>
In-Reply-To: <377690@nixpkgs.nixlore.dev>
References: <377690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377690/commits/90c37d31cb1228c2af2d6e70916720becc2c358e
X-GitHub-Login: conroy-cheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: conroy-cheers <conroy@corncheese.org>
---
 pkgs/development/compilers/gcc/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 38f17692cefa..2954a82ed646 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -423,7 +423,9 @@ pipe
           ;
         isGNU = true;
         hardeningUnsupportedFlags =
-          optional (!atLeast11) "zerocallusedregs"
+          optional (
+            !(atLeast11 && (targetPlatform.isx86_64 || targetPlatform.isAarch64 || targetPlatform.isSparc))
+          ) "zerocallusedregs"
           ++ optionals (!atLeast12) [
             "fortify3"
             "trivialautovarinit"
