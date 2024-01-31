From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tests/minio: fix broken minio test
Date: Wed, 31 Jan 2024 21:24:40 +0000
Message-ID: <285372.patch.06bdd03e0152@nixpkgs.nixlore.dev>
In-Reply-To: <285372@nixpkgs.nixlore.dev>
References: <285372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285372/commits/06bdd03e015219822f6713f7ea37051993f2cf74
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since last update minio pre allocates 2GiB of memory, so the test VM
needs more than that to not run out of memory.
---
 nixos/tests/minio.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index ece4864f771c..ef04e01f67b3 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -43,6 +43,8 @@ import ./make-test-python.nix ({ pkgs, ... }:
 
         # Minio requires at least 1GiB of free disk space to run.
         virtualisation.diskSize = 4 * 1024;
+        # Minio requires pre allocates 2GiB or memory, reserve some more
+        virtualisation.memorySize = 3072;
       };
     };
 
