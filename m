From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] natron: mark broken
Date: Mon, 16 Jun 2025 20:23:35 +0000
Message-ID: <417345.patch.1358736bcb35@nixpkgs.nixlore.dev>
In-Reply-To: <417345@nixpkgs.nixlore.dev>
References: <417345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417345/commits/1358736bcb35cd8e1cd3222976be3841657b66cb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/natron/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index d00356168ce5..c715c1fa3827 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -105,6 +105,7 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = [ maintainers.puffnfresh ];
     platforms = platforms.linux;
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
+    # error: 'LogMessageVoidify' is not a member of 'google'
+    broken = true;
   };
 }
