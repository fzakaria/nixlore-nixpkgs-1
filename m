From: "Boroczki, Lajos" <boroczki.lajos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] xauth path changed
Date: Sun, 29 Sep 2024 17:32:11 +0000
Message-ID: <345334.patch.4c786688739c@nixpkgs.nixlore.dev>
In-Reply-To: <345334@nixpkgs.nixlore.dev>
References: <345334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345334/commits/4c786688739c7122cb7d957c91455e25006a782a
X-GitHub-Login: blajos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/xrdp/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/remote/xrdp/default.nix b/pkgs/applications/networking/remote/xrdp/default.nix
index 74ba7ef7707d..d1882e3ddd13 100644
--- a/pkgs/applications/networking/remote/xrdp/default.nix
+++ b/pkgs/applications/networking/remote/xrdp/default.nix
@@ -96,7 +96,7 @@ let
     ];
 
     postPatch = ''
-      substituteInPlace sesman/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
+      substituteInPlace sesman/sesexec/xauth.c --replace "xauth -q" "${xorg.xauth}/bin/xauth -q"
 
       substituteInPlace configure.ac --replace /usr/include/ ""
     '';
