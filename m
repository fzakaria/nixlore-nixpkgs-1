From: "yakrobat" <yakrobat@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/18] Fix qt xcb issue
Date: Thu, 01 Feb 2024 22:51:54 +0000
Message-ID: <285660.patch.6b83b83c38ea@nixpkgs.nixlore.dev>
In-Reply-To: <285660@nixpkgs.nixlore.dev>
References: <285660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285660/commits/6b83b83c38ead460959b19b4ff9ab7418ee89ee5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xppen/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/xp/xppen/package.nix b/pkgs/by-name/xp/xppen/package.nix
index 72b60ac9ad49..ead000c9b2cb 100644
--- a/pkgs/by-name/xp/xppen/package.nix
+++ b/pkgs/by-name/xp/xppen/package.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation {
     hash = "sha256-A/dv6DpelH0NHjlGj32tKv37S+9q3F8cYByiYlMuqLg=";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook ];
+  nativeBuildInputs = [ autoPatchelfHook qt5.wrapQtAppsHook ];
 
   buildInputs = [ qt5.full libusb1 libGL ];
 
