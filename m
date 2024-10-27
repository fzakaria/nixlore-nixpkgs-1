From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.black: increase file descriptor limit
Date: Sun, 27 Oct 2024 20:48:54 +0000
Message-ID: <351747.patch.175950fbd413@nixpkgs.nixlore.dev>
In-Reply-To: <351747@nixpkgs.nixlore.dev>
References: <351747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351747/commits/175950fbd4138022a258ab68f28244023097861c
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check phase on darwin sometimes fails with a too many open files error.
increasing the file descriptor limit will prevent that
---
 pkgs/development/python-modules/black/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index f0cdcf2c2ea4..b828c7ca9172 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -80,6 +80,7 @@ buildPythonPackage rec {
 
   preCheck =
     ''
+      (($(ulimit -n) < 1024)) && ulimit -n 1024
       export PATH="$PATH:$out/bin"
 
       # The top directory /build matches black's DEFAULT_EXCLUDE regex.
