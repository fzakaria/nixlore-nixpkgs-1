From: "Francisco Demartino" <demartino.francisco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tweak: make it build on darwin
Date: Tue, 14 Nov 2023 15:53:00 +0000
Message-ID: <267476.patch.d8d73601f0ac@nixpkgs.nixlore.dev>
In-Reply-To: <267476@nixpkgs.nixlore.dev>
References: <267476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267476/commits/d8d73601f0ac5cd40a4484a1ab4fb703f7271c17
X-GitHub-Login: franciscod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/tweak/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/tweak/default.nix b/pkgs/applications/editors/tweak/default.nix
index 887a9a8e6923..f6b241c9d07f 100644
--- a/pkgs/applications/editors/tweak/default.nix
+++ b/pkgs/applications/editors/tweak/default.nix
@@ -11,11 +11,12 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ ncurses ];
   preBuild = "substituteInPlace Makefile --replace '$(DESTDIR)/usr/local' $out";
+  makeFlags = [ "CC:=$(CC)" "LINK:=$(CC)" ];
 
   meta = with lib; {
     description = "An efficient hex editor";
     homepage = "http://www.chiark.greenend.org.uk/~sgtatham/tweak";
     license = licenses.mit;
-    platforms = platforms.linux;
+    platforms = platforms.unix;
   };
 }
