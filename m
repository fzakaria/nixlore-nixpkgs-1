From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker: fix cross compilation by using the stdenv shell
Date: Sat, 10 May 2025 00:40:25 +0000
Message-ID: <405736.patch.a7a4a3d2848d@nixpkgs.nixlore.dev>
In-Reply-To: <405736@nixpkgs.nixlore.dev>
References: <405736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405736/commits/a7a4a3d2848d4e6524a1679dc048261d1f395493
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/docker/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
index c622bf18d993..5be14107857d 100644
--- a/pkgs/applications/virtualization/docker/default.nix
+++ b/pkgs/applications/virtualization/docker/default.nix
@@ -86,7 +86,7 @@ rec {
         };
 
         preBuild = ''
-          substituteInPlace Makefile --replace-warn "/bin/bash" "${lib.getExe bash}"
+          substituteInPlace Makefile --replace-warn "/bin/bash" "${stdenv.shell}"
         '';
 
         # docker/runc already include these patches / are not applicable
