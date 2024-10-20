From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] envision: Depend on host libc instead of glibc
Date: Sun, 20 Oct 2024 04:29:29 +0000
Message-ID: <349917.patch.b44ce2644a58@nixpkgs.nixlore.dev>
In-Reply-To: <349917@nixpkgs.nixlore.dev>
References: <349917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349917/commits/b44ce2644a58c385c5827325e2f2d214b7587860
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/envision/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index d1b942c5631b..4fc7f10a35b3 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -15,7 +15,7 @@ buildFHSEnv {
     pkgs:
     [ pkgs.envision-unwrapped ]
     ++ (with pkgs; [
-      glibc
+      stdenv.cc.libc
       gcc
     ])
     ++ (
