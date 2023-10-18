From: =?utf-8?q?L=C6=B0=C6=A1ng_Vi=E1=BB=87t_Ho=C3=A0ng?= <tcm4095@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qView: fix failed build when x11Support is false
Date: Wed, 18 Oct 2023 17:23:35 +0000
Message-ID: <261875.patch.5b689b360b87@nixpkgs.nixlore.dev>
In-Reply-To: <261875@nixpkgs.nixlore.dev>
References: <261875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261875/commits/5b689b360b87d6192e4a252d908510660d364e04
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/qview/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/graphics/qview/default.nix b/pkgs/applications/graphics/qview/default.nix
index b52431e723e8..9bba92a2b5b7 100644
--- a/pkgs/applications/graphics/qview/default.nix
+++ b/pkgs/applications/graphics/qview/default.nix
@@ -21,6 +21,8 @@ mkDerivation rec {
     hash = "sha256-h1K1Smfy875NoHtgUrOvZZp0IgcQdbyuQhXU9ndM4bA=";
   };
 
+  qmakeFlags = lib.optionals (!x11Support) [ "CONFIG+=NO_X11" ];
+
   nativeBuildInputs = [ qmake ];
 
   buildInputs = [
