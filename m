From: "Federico Beffa" <beffa@fbengineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xyce: install Python interface
Date: Mon, 21 Oct 2024 10:55:07 +0000
Message-ID: <350208.patch.aef6c9fff13b@nixpkgs.nixlore.dev>
In-Reply-To: <350208@nixpkgs.nixlore.dev>
References: <350208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350208/commits/aef6c9fff13b3a672b2fbcce0ad6306da0c98e4b
X-GitHub-Login: fedeinthemix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/electronics/xyce/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/science/electronics/xyce/default.nix b/pkgs/applications/science/electronics/xyce/default.nix
index 56fc59c08099..38ac1b2c8d73 100644
--- a/pkgs/applications/science/electronics/xyce/default.nix
+++ b/pkgs/applications/science/electronics/xyce/default.nix
@@ -170,6 +170,12 @@ stdenv.mkDerivation rec {
       install -t $doc/share/doc/${pname}-${version}/ $(basename $d.pdf)
       popd
     done
+
+    install -d $out/share/${pname}-${version}/python/
+    substitute utils/XyceCInterface/xyce_interface.py.cmake \
+               utils/XyceCInterface/xyce_interface.py \
+      --replace-fail "@CMAKE_INSTALL_PREFIX@" $out
+    install utils/XyceCInterface/xyce_interface.py $out/share/${pname}-${version}/python/
   '';
 
   meta = with lib; {
