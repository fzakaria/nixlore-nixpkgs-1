From: "Nelson Elhage" <nelhage@nelhage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xidel: Set platforms to platforms.all
Date: Tue, 11 Jun 2024 18:05:01 +0000
Message-ID: <319106.patch.850031ee9ce0@nixpkgs.nixlore.dev>
In-Reply-To: <319106@nixpkgs.nixlore.dev>
References: <319106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319106/commits/850031ee9ce0961aef02d46c61d81e5995217d1d
X-GitHub-Login: nelhage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Linux-only `platforms` setting dates to 10 years ago in 7f06428544897f9064db5520433393a8cb16a72f, where it was accompanied by the comment

> `# more platforms will be supported when we switch to source build`

That switch happened in 2021 in d14ea1499b7a3e373bf53dd4aa631a9352344564. I've confirmed that the current package builds just fine on my `aarch64-darwin` laptop.
---
 pkgs/tools/text/xidel/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/xidel/default.nix b/pkgs/tools/text/xidel/default.nix
index d7fefa2d495d..6a55a5d9e8b1 100644
--- a/pkgs/tools/text/xidel/default.nix
+++ b/pkgs/tools/text/xidel/default.nix
@@ -90,7 +90,7 @@ in stdenv.mkDerivation rec {
     mainProgram = "xidel";
     homepage = "https://www.videlibri.de/xidel.html";
     license = licenses.gpl3Plus;
-    platforms = platforms.linux;
+    platforms = platforms.all;
     maintainers = [ maintainers.bjornfor ];
   };
 }
