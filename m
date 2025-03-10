From: "Petr Zahradnik" <junior@zahradnik.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] litemdview: unbreak on GCC 14
Date: Mon, 10 Mar 2025 23:11:40 +0000
Message-ID: <388843.patch.b401edfa7ddc@nixpkgs.nixlore.dev>
In-Reply-To: <388843@nixpkgs.nixlore.dev>
References: <388843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388843/commits/b401edfa7ddc72b5580a17f26bf7938d3dc2eb42
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/litemdview/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/li/litemdview/package.nix b/pkgs/by-name/li/litemdview/package.nix
index a425d597c3e5..d2604522341b 100644
--- a/pkgs/by-name/li/litemdview/package.nix
+++ b/pkgs/by-name/li/litemdview/package.nix
@@ -30,6 +30,9 @@ stdenv.mkDerivation {
   ];
 
   meta = with lib; {
+  # Required for build with gcc-14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int";
+
     homepage = "https://notabug.org/g0tsu/litemdview";
     description = "Suckless markdown viewer";
     longDescription = ''
