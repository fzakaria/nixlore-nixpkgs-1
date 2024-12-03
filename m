From: "FliegendeWurst" <2012gdwu+github@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] mysql8: fix strictDeps = true
Date: Tue, 03 Dec 2024 12:14:57 +0000
Message-ID: <361434.patch.9aabeccb8c49@nixpkgs.nixlore.dev>
In-Reply-To: <361434@nixpkgs.nixlore.dev>
References: <361434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361434/commits/9aabeccb8c4931a46d2949d1861f427f868ca3aa
X-GitHub-Login: ophestra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/sql/mysql/8.0.x.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index e4427a495680..de8036a55bcc 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -12,7 +12,7 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-At/ZQ/lnQvf5zXiFWzJwjqTfVIycFK+Sc4F/O72dIrI=";
   };
 
-  nativeBuildInputs = [ bison cmake pkg-config ]
+  nativeBuildInputs = [ bison cmake pkg-config protobuf ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ rpcsvc-proto ];
 
   patches = [
@@ -34,6 +34,8 @@ stdenv.mkDerivation (finalAttrs: {
     cctools CoreServices developer_cmds DarwinTools
   ];
 
+  strictDeps = true;
+
   outputs = [ "out" "static" ];
 
   cmakeFlags = [
