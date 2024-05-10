From: "annalee" <168274788+annaleeleaves@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chromadb: increase file descriptor limit
Date: Fri, 10 May 2024 10:54:11 +0000
Message-ID: <310557.patch.27f29e4aeffe@nixpkgs.nixlore.dev>
In-Reply-To: <310557@nixpkgs.nixlore.dev>
References: <310557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310557/commits/27f29e4aeffe646c57c7d5867b8cdbacd1286a4d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chromadb/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
index 2042758efd8a..471b6111a93d 100644
--- a/pkgs/development/python-modules/chromadb/default.nix
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -132,6 +132,7 @@ buildPythonPackage rec {
   pytestFlagsArray = [ "-x" ];
 
   preCheck = ''
+    (($(ulimit -n) < 1024)) && ulimit -n 1024
     export HOME=$(mktemp -d)
   '';
 
