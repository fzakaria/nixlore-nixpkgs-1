From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.yamlpath: mark as broken
Date: Sun, 26 Nov 2023 21:32:16 +0000
Message-ID: <270267.patch.8bcbfc02e362@nixpkgs.nixlore.dev>
In-Reply-To: <270267@nixpkgs.nixlore.dev>
References: <270267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270267/commits/8bcbfc02e36286b8a751deb4b1a86eb29437c7a9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`yamlpath` depends on `ruamel.yaml` <= 0.17.21 [1], but the packaged
version in Nixpkgs is on version 0.17.32 by now. This breaks a lot
of the libraries own unit tests.

As I don't see anything in Nixpkgs depending on `yamlpath`, this simply
marks the package as broken.

[1]: https://github.com/wwkimball/yamlpath/blob/9bbddea5205147d49e612abb26cf1671a3861256/setup.py#L48

(cherry picked from commit 53b47693e1355525fbb9d0026bedf5b3bc060fce)
---
 pkgs/development/tools/yamlpath/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
index 2cfe916d8c8b..b044030c63f6 100644
--- a/pkgs/development/tools/yamlpath/default.nix
+++ b/pkgs/development/tools/yamlpath/default.nix
@@ -46,5 +46,6 @@ python3.pkgs.buildPythonApplication rec {
      '';
     license = licenses.isc;
     maintainers = with maintainers; [ Flakebi ];
+    broken = true;
   };
 }
