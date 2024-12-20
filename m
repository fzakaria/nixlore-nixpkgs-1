From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxcfs: fix cross compilation
Date: Fri, 20 Dec 2024 02:00:18 +0000
Message-ID: <366693.patch.3ad5810cd2c5@nixpkgs.nixlore.dev>
In-Reply-To: <366693@nixpkgs.nixlore.dev>
References: <366693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366693/commits/3ad5810cd2c526e23f2e942b956151fc70afe15a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxcfs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxcfs/package.nix b/pkgs/by-name/lx/lxcfs/package.nix
index 31008cc96a4a..ea42cec43672 100644
--- a/pkgs/by-name/lx/lxcfs/package.nix
+++ b/pkgs/by-name/lx/lxcfs/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     help2man
     makeWrapper
     ninja
-    (python3.withPackages (p: [ p.jinja2 ]))
+    (python3.pythonOnBuildForHost.withPackages (p: [ p.jinja2 ]))
     pkg-config
   ];
   buildInputs = [ fuse3 ];
