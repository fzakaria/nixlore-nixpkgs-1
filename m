From: "Jack Palauskas" <spookyjack123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update default.nix
Date: Sat, 11 May 2024 17:26:04 +0000
Message-ID: <310890.patch.09b642d90f7b@nixpkgs.nixlore.dev>
In-Reply-To: <310890@nixpkgs.nixlore.dev>
References: <310890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310890/commits/09b642d90f7b9d9358ea58dec556b51d963743a0
X-GitHub-Login: JackPala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make Urbit Vera 3.0 work with NixOS
---
 pkgs/misc/urbit/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/urbit/default.nix b/pkgs/misc/urbit/default.nix
index fe31ca17f6aa..c62548ab89e9 100644
--- a/pkgs/misc/urbit/default.nix
+++ b/pkgs/misc/urbit/default.nix
@@ -10,15 +10,15 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "urbit";
-  version = "2.12";
+  version = "3.0";
 
   src = fetchzip {
     url = "https://github.com/urbit/vere/releases/download/vere-v${version}/${platform}.tgz";
     sha256 = {
-      x86_64-linux = "sha256-N8RYlafw0HcmtGAQMKQb1cG7AivOpWS/5rU8CESJWAw=";
-      aarch64-linux = "sha256-RsBtwxSdqHVXMk7or1nPAFWd6Ypa0SqjpTihv8riyk4=";
-      x86_64-darwin = "sha256-/QPI66/gl3mlQHc+8zrEyP4/Hv5vwXlEx1cW2mP33IY=";
-      aarch64-darwin = "sha256-+2DYohaBxVcR1ZOjuk6GWcNpzb6aJMXq6BxwWw1OeIY=";
+      x86_64-linux = "sha256-wQY3I/HM816vI2NYAvtaYDga64n3nkUEtNd6G8w3hgU=";
+      aarch64-linux = "sha256-ZQMzIkvdy+hL2a2eB2bgIFXmCfEdn+f3sKQ8vwVVqPg=";
+      x86_64-darwin = "sha256-OWKJQUE061CVgPTbF9y30a65I/iGiqQvBGQMViUTqEc=";
+      aarch64-darwin = "sha256-4ksk7XRobjvYMMkWjB0Ka7/Te8E3ddo9eDFx3lgYpZI=";
     }.${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
   };
 
