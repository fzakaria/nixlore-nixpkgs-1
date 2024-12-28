From: "Nicky Mouha" <nmouha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tsocks: fix ./configure error
Date: Sat, 28 Dec 2024 19:19:32 +0000
Message-ID: <368900.patch.b6a96acaa73b@nixpkgs.nixlore.dev>
In-Reply-To: <368900@nixpkgs.nixlore.dev>
References: <368900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368900/commits/b6a96acaa73ba0bba0499039721c224674ad55bc
X-GitHub-Login: nmouha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ts/tsocks/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ts/tsocks/package.nix b/pkgs/by-name/ts/tsocks/package.nix
index 2619380fdafb..1e0949019dd6 100644
--- a/pkgs/by-name/ts/tsocks/package.nix
+++ b/pkgs/by-name/ts/tsocks/package.nix
@@ -17,6 +17,7 @@ stdenv.mkDerivation rec {
 
   preConfigure = ''
     sed -i -e "s,\\\/usr,"$(echo $out|sed -e "s,\\/,\\\\\\\/,g")",g" tsocks
+    sed -i -e "s,^main(){return(0);}$,int main(){return(0);}," configure
     substituteInPlace tsocks --replace /usr $out
   '';
 
