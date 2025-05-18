From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: set puregogtk env var correctly
Date: Sun, 18 May 2025 00:43:37 +0000
Message-ID: <408210.patch.8b39beedf517@nixpkgs.nixlore.dev>
In-Reply-To: <408210@nixpkgs.nixlore.dev>
References: <408210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408210/commits/8b39beedf5171756a32eb7f9f7107b824f85f9c0
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index f0b229ce690d..286e054be3c9 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -137,7 +137,7 @@ buildGoModule (finalAttrs: {
           winetricks
         ]
       } \
-      --prefix PUREGOTK_LIB_FOLDER : ${finalAttrs.passthru.libraryPath}/lib
+      --set-default PUREGOTK_LIB_FOLDER ${finalAttrs.passthru.libraryPath}/lib
   '';
 
   passthru = {
