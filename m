From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] omnom: install addons in postInstall
Date: Tue, 01 Jul 2025 06:39:09 +0000
Message-ID: <421398.patch.a5ecf849c51e@nixpkgs.nixlore.dev>
In-Reply-To: <421398@nixpkgs.nixlore.dev>
References: <421398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421398/commits/a5ecf849c51e78254a28580e9ee14febadfe3eba
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omnom/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omnom/package.nix b/pkgs/by-name/om/omnom/package.nix
index ecfcc0e3ebb7..21e88dac825d 100644
--- a/pkgs/by-name/om/omnom/package.nix
+++ b/pkgs/by-name/om/omnom/package.nix
@@ -34,14 +34,12 @@ buildGoModule (finalAttrs: {
     "-w"
   ];
 
-  postBuild = ''
+  postInstall = ''
     mkdir -p $out/share/addons
 
     # Copy Firefox and Chrome addons
     cp -r ${finalAttrs.passthru.omnom-addons}/*.zip $out/share/addons
-  '';
 
-  postInstall = ''
     mkdir -p $out/share/examples
 
     cp -r static templates $out/share
