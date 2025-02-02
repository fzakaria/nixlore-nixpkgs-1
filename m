From: "Graham Dennis" <graham.dennis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdformat: Support more than 1 plugin at a time
Date: Sun, 02 Feb 2025 09:30:31 +0000
Message-ID: <378763.patch.ac3a106abbfc@nixpkgs.nixlore.dev>
In-Reply-To: <378763@nixpkgs.nixlore.dev>
References: <378763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378763/commits/ac3a106abbfcf15477bb8656ca4accd396e89bd6
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdformat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/md/mdformat/package.nix b/pkgs/by-name/md/mdformat/package.nix
index 84769e3bd273..69e10aee1c6f 100644
--- a/pkgs/by-name/md/mdformat/package.nix
+++ b/pkgs/by-name/md/mdformat/package.nix
@@ -26,7 +26,7 @@ let
         };
       }
       ''
-        buildPythonPath $plugins
+        buildPythonPath "$plugins"
         makeWrapper ${lib.getExe python.pkgs.mdformat} $out/bin/mdformat \
           --suffix PYTHONPATH : "$program_PYTHONPATH"
       '';
