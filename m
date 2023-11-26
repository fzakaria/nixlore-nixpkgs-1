From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.yamlpath: explain why the package is broken
Date: Sun, 26 Nov 2023 21:32:17 +0000
Message-ID: <270267.patch.b6b9d25e1829@nixpkgs.nixlore.dev>
In-Reply-To: <270267@nixpkgs.nixlore.dev>
References: <270267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270267/commits/b6b9d25e18297d3406aa0f23e7dfbeccb009d12e
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Fabian Affolter <mail@fabian-affolter.ch>
(cherry picked from commit 02e9c1685daeaf9fd4c132b1cd78ccf4bd4cf580)
---
 pkgs/development/tools/yamlpath/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/yamlpath/default.nix b/pkgs/development/tools/yamlpath/default.nix
index b044030c63f6..8bb0fcc8311c 100644
--- a/pkgs/development/tools/yamlpath/default.nix
+++ b/pkgs/development/tools/yamlpath/default.nix
@@ -46,6 +46,9 @@ python3.pkgs.buildPythonApplication rec {
      '';
     license = licenses.isc;
     maintainers = with maintainers; [ Flakebi ];
+
+   # No support for ruamel.yaml > 0.17.21
+   # https://github.com/wwkimball/yamlpath/issues/217
     broken = true;
   };
 }
