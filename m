From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb: Fix darwin
Date: Mon, 18 Mar 2024 02:48:42 +0000
Message-ID: <296796.patch.cb52c9bb10d4@nixpkgs.nixlore.dev>
In-Reply-To: <296796@nixpkgs.nixlore.dev>
References: <296796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296796/commits/cb52c9bb10d42ecd746134d92a10348e6b922afc
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/nosql/mongodb/mongodb.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 928e50a0ae8c..a51144c48d4e 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -144,6 +144,7 @@ in stdenv.mkDerivation rec {
   preBuild = ''
     sconsFlags+=" CC=$CC"
     sconsFlags+=" CXX=$CXX"
+  '' + optionalString (!stdenv.isDarwin) ''
     sconsFlags+=" AR=$AR"
   '' + optionalString stdenv.isAarch64 ''
     sconsFlags+=" CCFLAGS='-march=armv8-a+crc'"
