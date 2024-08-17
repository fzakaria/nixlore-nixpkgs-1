From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] darwin.xcode: set sourceProvenance
Date: Sat, 17 Aug 2024 00:20:55 +0000
Message-ID: <335271.patch.8087aa0d92dc@nixpkgs.nixlore.dev>
In-Reply-To: <335271@nixpkgs.nixlore.dev>
References: <335271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335271/commits/8087aa0d92dcdaef5633c28af1a5e81b83ae3f52
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/darwin/xcode/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/darwin/xcode/default.nix b/pkgs/os-specific/darwin/xcode/default.nix
index 1b7949dcb124..3ed088a660c2 100644
--- a/pkgs/os-specific/darwin/xcode/default.nix
+++ b/pkgs/os-specific/darwin/xcode/default.nix
@@ -38,6 +38,7 @@ let requireXcode = version: sha256:
       description = "Apple's XCode SDK";
       license = licenses.unfree;
       platforms = platforms.darwin ++ platforms.linux;
+      sourceProvenance = [ sourceTypes.binaryNativeCode ];
     };
 
   in app.overrideAttrs ( oldAttrs: oldAttrs // { inherit meta; });
