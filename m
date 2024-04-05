From: "teto sse" <doctor-fakeemail@novadiscovery.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] local-ai: inherit cudaSupport from config
Date: Fri, 05 Apr 2024 09:27:01 +0000
Message-ID: <301780.patch.9e43c8b1bcce@nixpkgs.nixlore.dev>
In-Reply-To: <301780@nixpkgs.nixlore.dev>
References: <301780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301780/commits/9e43c8b1bcce6799f3ab98d2dbaa4ba22106792a
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.cudaSupport should help enable cuda systemwide but local-ai
ignored it
---
 pkgs/top-level/all-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d9fbfdaae592..0dae64c0cf76 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4372,6 +4372,10 @@ with pkgs;
     inherit (config) cudaSupport;
   };
 
+  local-ai = callPackage ../by-name/lo/local-ai/package.nix {
+    with_cublas = config.cudaSupport;
+  };
+
   tensorflow-lite = callPackage ../development/libraries/science/math/tensorflow-lite { };
 
   tiny-cuda-nn = callPackage ../development/libraries/science/math/tiny-cuda-nn { };
