From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libepoxy: propagate buildInputs
Date: Thu, 01 May 2025 22:45:52 +0000
Message-ID: <403479.patch.f1376ca33b3a@nixpkgs.nixlore.dev>
In-Reply-To: <403479@nixpkgs.nixlore.dev>
References: <403479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403479/commits/f1376ca33b3ab5ee5c0a02e2bae01f3da0e31c6b
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages that depend on libepoxy fail to build due to libGL and
libX11 not being present during the build. One example is `qemu_xen`
(or really any QEMU built with GL support), as it's built with libepoxy,
which links against libGL, but since libGL isn't present, the build fails.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/li/libepoxy/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libepoxy/package.nix b/pkgs/by-name/li/libepoxy/package.nix
index 1a99df8bdf55..236b97dd0511 100644
--- a/pkgs/by-name/li/libepoxy/package.nix
+++ b/pkgs/by-name/li/libepoxy/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
-  buildInputs =
+  propagatedBuildInputs =
     lib.optionals (x11Support && !stdenv.hostPlatform.isDarwin) [
       libGL
     ]
