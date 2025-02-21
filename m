From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] altdns: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:04:58 +0000
Message-ID: <383991.patch.ee53f78d674e@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/ee53f78d674efafe30aa055532fe3185a806fc78
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/altdns/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/altdns/package.nix b/pkgs/by-name/al/altdns/package.nix
index f9e701eb91d5..549576644db7 100644
--- a/pkgs/by-name/al/altdns/package.nix
+++ b/pkgs/by-name/al/altdns/package.nix
@@ -16,12 +16,7 @@ python3.pkgs.buildPythonApplication {
     hash = "sha256-ElY6AZ7IBnOh7sRWNSQNmq7AYGlnjvYRn8/U+29BwWA=";
   };
 
-  prePatch = ''
-    substituteInPlace requirements.txt \
-      --replace-fail "argparse" ""
-    substituteInPlace setup.py \
-      --replace-fail "argparse" ""
-  '';
+  pythonRemoveDeps = [ "argparse" ];
 
   build-system = with python3.pkgs; [
     setuptools
