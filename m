From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] creds: migrate to pythonRelaxDepsHook
Date: Fri, 21 Feb 2025 17:04:59 +0000
Message-ID: <383991.patch.b6f8f1d564bc@nixpkgs.nixlore.dev>
In-Reply-To: <383991@nixpkgs.nixlore.dev>
References: <383991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383991/commits/b6f8f1d564bc5a450361fb726143ff04e639055c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/creds/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/creds/package.nix b/pkgs/by-name/cr/creds/package.nix
index 5bb3bb793cfd..bbf3bf544c04 100644
--- a/pkgs/by-name/cr/creds/package.nix
+++ b/pkgs/by-name/cr/creds/package.nix
@@ -16,10 +16,10 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-CtwGSF3EGcPqL49paNRCsB2qxYjKpCLqyRsC67nAyVk=";
   };
 
+  pythonRelaxDeps = [ "tinydb" ];
+  pythonRemoveDeps = [ "pathlib" ];
+
   postPatch = ''
-    substituteInPlace requirements.txt \
-      --replace "tinydb==4.3" "tinydb" \
-      --replace "pathlib" ""
     substituteInPlace creds \
       --replace "pathlib.Path(__file__).parent" "pathlib.Path.home()"
   '';
