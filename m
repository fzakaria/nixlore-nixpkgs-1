From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hatch: fix tests on Darwin
Date: Sun, 18 Aug 2024 20:37:12 +0000
Message-ID: <335675.patch.93cd2ac2d80c@nixpkgs.nixlore.dev>
In-Reply-To: <335675@nixpkgs.nixlore.dev>
References: <335675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335675/commits/93cd2ac2d80cf0206fbe9c3148577df628c60280
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hatch/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/hatch/package.nix b/pkgs/by-name/ha/hatch/package.nix
index c3c760abafec..509210a71c20 100644
--- a/pkgs/by-name/ha/hatch/package.nix
+++ b/pkgs/by-name/ha/hatch/package.nix
@@ -4,6 +4,7 @@
 , python3
 , cargo
 , git
+, ps
 , uv
 }:
 
@@ -50,7 +51,7 @@ python3.pkgs.buildPythonApplication rec {
     pytest-mock
     pytest-xdist
     setuptools
-  ]);
+  ]) ++ lib.optionals stdenv.isDarwin [ ps ];
 
   preCheck = ''
     export HOME=$(mktemp -d);
