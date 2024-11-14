From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] thrift: fix strictDeps = true
Date: Thu, 14 Nov 2024 07:43:08 +0000
Message-ID: <355844.patch.06dbae6df3b5@nixpkgs.nixlore.dev>
In-Reply-To: <355844@nixpkgs.nixlore.dev>
References: <355844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355844/commits/06dbae6df3b5fe46d8a926d8757906f3f17b1a35
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thrift/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/th/thrift/package.nix b/pkgs/by-name/th/thrift/package.nix
index 589f03c68858..cbb7e5967f40 100644
--- a/pkgs/by-name/th/thrift/package.nix
+++ b/pkgs/by-name/th/thrift/package.nix
@@ -34,14 +34,16 @@ stdenv.mkDerivation rec {
     pkg-config
     python3
     python3.pkgs.setuptools
+  ] ++ lib.optionals (!static) [
+    python3.pkgs.twisted
   ];
 
   buildInputs = [
     boost
-  ] ++ lib.optionals (!static) [
-    (python3.withPackages (ps: [ps.twisted]))
   ];
 
+  strictDeps = true;
+
   propagatedBuildInputs = [
     libevent
     openssl
