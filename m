From: "sanana" <umutinanerdogan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gcc: enable withoutTargetLibc if target libc is null
Date: Tue, 15 Jul 2025 10:10:52 +0000
Message-ID: <425376.patch.dac54d4b4876@nixpkgs.nixlore.dev>
In-Reply-To: <425376@nixpkgs.nixlore.dev>
References: <425376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425376/commits/dac54d4b48767f7ae94f2d57900f4813c49c9168
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gcc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index a3d54f1b8525..79f65b08a542 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -39,7 +39,7 @@
   name ? "gcc",
   libcCross ? null,
   threadsCross ? { }, # for MinGW
-  withoutTargetLibc ? false,
+  withoutTargetLibc ? stdenv.targetPlatform.libc == null,
   flex,
   gnused ? null,
   buildPackages,
