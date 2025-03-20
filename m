From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdm: use replace-fail
Date: Thu, 20 Mar 2025 16:16:45 +0000
Message-ID: <391601.patch.f802335bdabb@nixpkgs.nixlore.dev>
In-Reply-To: <391601@nixpkgs.nixlore.dev>
References: <391601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391601/commits/f802335bdabbfb3efc319e583b2422eff960b1a9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

because if it fails, we want to know
---
 pkgs/by-name/pd/pdm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pd/pdm/package.nix b/pkgs/by-name/pd/pdm/package.nix
index b89368fc0068..fdcaae9e1c2d 100644
--- a/pkgs/by-name/pd/pdm/package.nix
+++ b/pkgs/by-name/pd/pdm/package.nix
@@ -101,7 +101,7 @@ python.pkgs.buildPythonApplication rec {
   preCheck = ''
     export HOME=$TMPDIR
     substituteInPlace tests/cli/test_run.py \
-      --replace-warn "/bin/bash" "${runtimeShell}"
+      --replace-fail "/bin/bash" "${runtimeShell}"
   '';
 
   disabledTests = [
