From: "quinneden" <quinnyxboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] add lib.badPlatforms attribute
Date: Fri, 20 Dec 2024 23:13:07 +0000
Message-ID: <366956.patch.b8a9cd425082@nixpkgs.nixlore.dev>
In-Reply-To: <366956@nixpkgs.nixlore.dev>
References: <366956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366956/commits/b8a9cd42508279a3e026efb1553639bdba0ddf15
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/th/thorium/package.nix b/pkgs/by-name/th/thorium/package.nix
index 51f31ff198ab..eedcd01d45dc 100644
--- a/pkgs/by-name/th/thorium/package.nix
+++ b/pkgs/by-name/th/thorium/package.nix
@@ -35,6 +35,12 @@ stdenv.mkDerivation (finalAttrs: rec {
     license = lib.licenses.bsd3;
     mainProgram = "thorium";
     maintainers = [ lib.maintainers.quinneden ];
-    platforms = [ "aarch64-darwin" ];
+    platforms = [ "aarch64-darwin" ]; # Upstream issue with building on x86_64-darwin, latest version only aarch64-darwin currently.
+    badPlatforms = [
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
+    # undmg has a problem reading the dmg file during the unpack phase on systems other than aarch64-darwin.
+    # TODO: another way to unpack with this dependency?
   };
 })
