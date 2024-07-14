From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] icoextract: add missing -t to install command
Date: Sun, 14 Jul 2024 20:47:19 +0000
Message-ID: <327204.patch.c1f7abaefebb@nixpkgs.nixlore.dev>
In-Reply-To: <327204@nixpkgs.nixlore.dev>
References: <327204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327204/commits/c1f7abaefebbbb662523b5f859072674bae60fe7
X-GitHub-Login: d-xo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ic/icoextract/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ic/icoextract/package.nix b/pkgs/by-name/ic/icoextract/package.nix
index 2cb81016e56e..8565bff672fd 100644
--- a/pkgs/by-name/ic/icoextract/package.nix
+++ b/pkgs/by-name/ic/icoextract/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
     substituteInPlace exe-thumbnailer.thumbnailer \
       --replace Exec=exe-thumbnailer Exec=$out/bin/exe-thumbnailer
 
-    install -Dm644 exe-thumbnailer.thumbnailer $out/share/thumbnailers
+    install -Dm644 exe-thumbnailer.thumbnailer -t $out/share/thumbnailers
   '';
 
   meta = with lib; {
