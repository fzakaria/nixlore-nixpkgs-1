From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] postgresql: enable tests on darwin
Date: Sat, 08 Jun 2024 22:36:42 +0000
Message-ID: <318383.patch.dc4555e79d80@nixpkgs.nixlore.dev>
In-Reply-To: <318383@nixpkgs.nixlore.dev>
References: <318383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318383/commits/dc4555e79d8073c28e680e2b27b6e28634d81650
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

they were disabled in 0c3b7ea547d534f26140e42526475fbc4a514f59 but seems
to be working now
---
 pkgs/servers/sql/postgresql/generic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index 9104396a3f8c..6e96cbb3f76a 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -194,7 +194,7 @@ let
         wrapProgram $out/bin/initdb --prefix PATH ":" ${glibc.bin}/bin
       '';
 
-    doCheck = !stdenv'.isDarwin;
+    doCheck = true;
     # autodetection doesn't seem to able to find this, but it's there.
     checkTarget = "check";
 
