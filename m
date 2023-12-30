From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.openllm-client: revert "fix `optional-dependencies` attribute"
Date: Sat, 30 Dec 2023 16:48:25 +0000
Message-ID: <277751.patch.d1a64ffb9eb7@nixpkgs.nixlore.dev>
In-Reply-To: <277751@nixpkgs.nixlore.dev>
References: <277751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277751/commits/d1a64ffb9eb79c202d8c7104d71ae83e1ed1ab53
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7a851d25937ca85f4f42d8f16024dc74f7f3243e.

Instead of dropping `transformers.agents` use let's provide it instead.
---
 pkgs/development/python-modules/openllm-client/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openllm-client/default.nix b/pkgs/development/python-modules/openllm-client/default.nix
index 082111392778..a1cc4fcc921e 100644
--- a/pkgs/development/python-modules/openllm-client/default.nix
+++ b/pkgs/development/python-modules/openllm-client/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
       transformers
       # diffusers
       soundfile
-    ];
+    ] ++ transformers.optional-dependencies.agents;
     full = passthru.optional-dependencies.grpc ++ passthru.optional-dependencies.agents;
   };
 
