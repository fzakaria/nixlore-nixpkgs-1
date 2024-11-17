From: "jjtt" <3908945+jjtt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cfv: avoid file descriptor warn from tests
Date: Sun, 17 Nov 2024 18:14:35 +0000
Message-ID: <356778.patch.5ad45e8e4d6f@nixpkgs.nixlore.dev>
In-Reply-To: <356778@nixpkgs.nixlore.dev>
References: <356778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356778/commits/5ad45e8e4d6fdb372af759bbfaabce741821dbea
X-GitHub-Login: jjtt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/cfv-project/cfv/issues/22
---
 pkgs/by-name/cf/cfv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cf/cfv/package.nix b/pkgs/by-name/cf/cfv/package.nix
index dcac59f78f1d..46d62a01571b 100644
--- a/pkgs/by-name/cf/cfv/package.nix
+++ b/pkgs/by-name/cf/cfv/package.nix
@@ -24,6 +24,7 @@ python3.pkgs.buildPythonApplication rec {
   checkPhase = ''
     runHook preCheck
     cd test
+    ulimit -n 4096
     python3 test.py
     runHook postCheck
   '';
