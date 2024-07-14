From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] icoextract: add missing -t to install command
Date: Sun, 14 Jul 2024 00:56:25 +0000
Message-ID: <326967.patch.13144909978b@nixpkgs.nixlore.dev>
In-Reply-To: <326967@nixpkgs.nixlore.dev>
References: <326967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326967/commits/13144909978b8f2186bccd89470d519697830c5a
X-GitHub-Login: donovanglover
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
