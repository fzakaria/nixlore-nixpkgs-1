From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vectorcode: add bundled chromadb to path
Date: Mon, 23 Jun 2025 18:56:04 +0000
Message-ID: <419344.patch.10a5a91bc0a8@nixpkgs.nixlore.dev>
In-Reply-To: <419344@nixpkgs.nixlore.dev>
References: <419344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419344/commits/10a5a91bc0a8093d22b2d7d8f696dd084ddf47ca
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index c02fcfe37131..8d69ef0eb627 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -113,6 +113,16 @@ python.pkgs.buildPythonApplication rec {
     installShellCompletion vectorcode.{bash,zsh}
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/vectorcode \
+      --prefix PYTHONPATH : "$PYTHONPATH" \
+      --set PATH ${
+        lib.makeBinPath [
+          python
+        ]
+      };
+  '';
+
   pythonImportsCheck = [ "vectorcode" ];
 
   nativeCheckInputs =
