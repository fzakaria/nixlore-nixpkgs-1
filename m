From: "Coosis" <1159727122@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] codelldb: init at 1.10.0
Date: Wed, 28 Aug 2024 03:13:55 +0000
Message-ID: <337849.patch.a4239187f2b1@nixpkgs.nixlore.dev>
In-Reply-To: <337849@nixpkgs.nixlore.dev>
References: <337849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337849/commits/a4239187f2b1dd0567db65f399548e8def3f652c
X-GitHub-Login: Coosis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/codelldb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/codelldb/package.nix b/pkgs/by-name/co/codelldb/package.nix
index 4e64ae123aa3..809cd227e3f6 100644
--- a/pkgs/by-name/co/codelldb/package.nix
+++ b/pkgs/by-name/co/codelldb/package.nix
@@ -29,12 +29,12 @@ let
       sha256 = "0hbs2rr4r8zlii3srbc9xbmn5wm3p88cdsx85xp2vibbf9d7kc2a";
     };
   };
-  binary = lib.optionals (binaries ? stdenv.system) [
+  binary = (
     binaries.${stdenv.system} or {
       url = "";
       sha256 = "";
     }
-  ] [ 0 ];
+  );
 in
 stdenv.mkDerivation {
   pname = "codelldb";
