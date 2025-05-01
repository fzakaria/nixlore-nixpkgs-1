From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdfsam-basic: disable build on aarch64-linux
Date: Thu, 01 May 2025 18:00:16 +0000
Message-ID: <403378.patch.0e296c1be3a9@nixpkgs.nixlore.dev>
In-Reply-To: <403378@nixpkgs.nixlore.dev>
References: <403378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403378/commits/0e296c1be3a9753ac3615eb8ebbb9e10a977d283
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The .deb file contains x86_64-linux shared objects
---
 pkgs/applications/misc/pdfsam-basic/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/pdfsam-basic/default.nix b/pkgs/applications/misc/pdfsam-basic/default.nix
index a67a1821d554..0744f0f0273b 100644
--- a/pkgs/applications/misc/pdfsam-basic/default.nix
+++ b/pkgs/applications/misc/pdfsam-basic/default.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
       binaryNativeCode
     ];
     license = licenses.agpl3Plus;
-    platforms = platforms.linux;
+    platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ _1000101 ];
   };
 }
