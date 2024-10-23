From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hplip: remove enum-compat
Date: Wed, 23 Oct 2024 20:06:46 +0000
Message-ID: <350778.patch.274118af66a5@nixpkgs.nixlore.dev>
In-Reply-To: <350778@nixpkgs.nixlore.dev>
References: <350778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350778/commits/274118af66a52fcfc158ad3c43bc1caff0969e91
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not needed on newer Python releases
---
 pkgs/misc/drivers/hplip/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/drivers/hplip/default.nix b/pkgs/misc/drivers/hplip/default.nix
index fa3c2aad09fd..cba838569ffa 100644
--- a/pkgs/misc/drivers/hplip/default.nix
+++ b/pkgs/misc/drivers/hplip/default.nix
@@ -89,7 +89,6 @@ python311Packages.buildPythonApplication {
   ] ++ lib.optionals withQt5 [
     pyqt5
     pyqt5-sip
-    enum-compat
   ];
 
   makeWrapperArgs = [ "--prefix" "PATH" ":" "${nettools}/bin" ];
