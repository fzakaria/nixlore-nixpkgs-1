From: "Pierre Allix" <pierre.allix.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cassandra: try using python311 packages to fix failing tests
Date: Fri, 16 Aug 2024 11:08:32 +0000
Message-ID: <335084.patch.ed4a1c2451de@nixpkgs.nixlore.dev>
In-Reply-To: <335084@nixpkgs.nixlore.dev>
References: <335084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335084/commits/ed4a1c2451deb8199317803d6668d575d0513681
X-GitHub-Login: pallix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/cassandra/generic.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/nosql/cassandra/generic.nix b/pkgs/servers/nosql/cassandra/generic.nix
index 4b44bdf2a697..a954345dbb0f 100644
--- a/pkgs/servers/nosql/cassandra/generic.nix
+++ b/pkgs/servers/nosql/cassandra/generic.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchurl
-, python3Packages
+, python311Packages
 , makeWrapper
 , gawk
 , bash
@@ -40,11 +40,11 @@ stdenv.mkDerivation rec {
     url = "mirror://apache/cassandra/${version}/apache-cassandra-${version}-bin.tar.gz";
   };
 
-  pythonPath = with python3Packages; [ cassandra-driver ];
+  pythonPath = with python311Packages; [ cassandra-driver ];
 
-  nativeBuildInputs = [ python3Packages.wrapPython ];
+  nativeBuildInputs = [ python311Packages.wrapPython ];
 
-  buildInputs = [ python3Packages.python ] ++ pythonPath;
+  buildInputs = [ python311Packages.python ] ++ pythonPath;
 
   installPhase = ''
     runHook preInstall
