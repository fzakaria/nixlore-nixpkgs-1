From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python312Packages.pytradfri: more precise broken condition
Date: Mon, 30 Dec 2024 12:49:48 +0000
Message-ID: <369388.patch.155dca7c8556@nixpkgs.nixlore.dev>
In-Reply-To: <369388@nixpkgs.nixlore.dev>
References: <369388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369388/commits/155dca7c8556ea204e077a5e9067f8c6dff3e419
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytradfri/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pytradfri/default.nix b/pkgs/development/python-modules/pytradfri/default.nix
index 8227ac484641..0619fb5eeadf 100644
--- a/pkgs/development/python-modules/pytradfri/default.nix
+++ b/pkgs/development/python-modules/pytradfri/default.nix
@@ -43,6 +43,6 @@ buildPythonPackage rec {
     license = licenses.mit;
     maintainers = with maintainers; [ dotlambda ];
     # https://github.com/home-assistant-libs/pytradfri/issues/720
-    broken = versionAtLeast pydantic.version "2";
+    broken = versionAtLeast pydantic.version "2" && versionAtLeast version "10";
   };
 }
