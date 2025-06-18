From: "Matt Sturgeon" <matt@sturgeon.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vectorcode: add python passthru
Date: Wed, 18 Jun 2025 11:46:28 +0000
Message-ID: <417811.patch.f40c50966574@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811/commits/f40c50966574298066d4a16b54053affd15bfda1
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows accessing the overridden chromadb in the overridden python
instance.
---
 pkgs/by-name/ve/vectorcode/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 6113bfa084ca..ca61d11be394 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -148,6 +148,12 @@ python.pkgs.buildPythonApplication rec {
     "test_supported_rerankers_initialization"
   ];
 
+  passthru = {
+    # Expose these overridden inputs for debugging
+    inherit python;
+    inherit (python.pkgs) chromadb;
+  };
+
   meta = {
     description = "Code repository indexing tool to supercharge your LLM experience";
     homepage = "https://github.com/Davidyz/VectorCode";
