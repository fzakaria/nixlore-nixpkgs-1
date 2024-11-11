From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xmlcopyeditor: fix darwin build
Date: Mon, 11 Nov 2024 23:15:56 +0000
Message-ID: <355301.patch.d9eab9528a96@nixpkgs.nixlore.dev>
In-Reply-To: <355301@nixpkgs.nixlore.dev>
References: <355301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355301/commits/d9eab9528a96be0f2d82d36eb97538b819e596ff
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xm/xmlcopyeditor/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/xm/xmlcopyeditor/package.nix b/pkgs/by-name/xm/xmlcopyeditor/package.nix
index ee5e1562e9b4..6e614460b8b6 100644
--- a/pkgs/by-name/xm/xmlcopyeditor/package.nix
+++ b/pkgs/by-name/xm/xmlcopyeditor/package.nix
@@ -48,6 +48,8 @@ stdenv.mkDerivation (finalAttrs: {
     xercesc
   ];
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
   enableParallelBuilding = true;
 
   meta = {
