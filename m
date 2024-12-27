From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] koreader: 2024.04 -> 2024.11
Date: Fri, 27 Dec 2024 19:35:40 +0000
Message-ID: <368622.patch.5abe8bcffb79@nixpkgs.nixlore.dev>
In-Reply-To: <368622@nixpkgs.nixlore.dev>
References: <368622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368622/commits/5abe8bcffb796e3a58f7b3634f3f490bbd19fd3a
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/koreader/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ko/koreader/package.nix b/pkgs/by-name/ko/koreader/package.nix
index a68d94b92287..169b083878ad 100644
--- a/pkgs/by-name/ko/koreader/package.nix
+++ b/pkgs/by-name/ko/koreader/package.nix
@@ -11,13 +11,14 @@
   luajit,
   sdcv,
   SDL2,
+  nix-update-script,
 }:
 let
   luajit_lua52 = luajit.override { enable52Compat = true; };
 in
 stdenv.mkDerivation rec {
   pname = "koreader";
-  version = "2024.04";
+  version = "2024.11";
 
   src =
     {
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
       };
       x86_64-linux = fetchurl {
         url = "https://github.com/koreader/koreader/releases/download/v${version}/koreader-${version}-amd64.deb";
-        hash = "sha256-hqJRZDZqzPNLK/8Bb+Oay70JqKAMKB0Epbbzeu5npLw=";
+        hash = "sha256-ibehFrOcJqhM+CMAcHDn3Xwy6CueB8kdnoYMMDe/2Js=";
       };
     }
     .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
@@ -78,6 +79,10 @@ stdenv.mkDerivation rec {
     }
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = with lib; {
     homepage = "https://github.com/koreader/koreader";
     changelog = "https://github.com/koreader/koreader/releases/tag/v${version}";
@@ -93,6 +98,7 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       contrun
       neonfuz
+      liberodark
     ];
   };
 }
