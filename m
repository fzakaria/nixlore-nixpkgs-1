From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.amazon-kclpy: mark as broken
Date: Thu, 23 May 2024 15:43:14 +0000
Message-ID: <314023.patch.40d5481096d3@nixpkgs.nixlore.dev>
In-Reply-To: <314023@nixpkgs.nixlore.dev>
References: <314023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314023/commits/40d5481096d3b8d7ad2c315bf665b4cb352f8117
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

amazon-kclpy requires download of jar files at build time, but we don't
know how to handle that

(cherry picked from commit 3260679a3e3ca3faebe21e1c515913d657c3c402)
---
 pkgs/development/python-modules/amazon-kclpy/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/amazon-kclpy/default.nix b/pkgs/development/python-modules/amazon-kclpy/default.nix
index 194533084a0d..3186ade26999 100644
--- a/pkgs/development/python-modules/amazon-kclpy/default.nix
+++ b/pkgs/development/python-modules/amazon-kclpy/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/awslabs/amazon-kinesis-client-python";
     license = licenses.asl20;
     maintainers = with maintainers; [ psyanticy ];
+    broken = true;
   };
 }
