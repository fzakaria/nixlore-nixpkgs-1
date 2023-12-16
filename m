From: "Raito Bezarius" <masterancpp@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] opsdroid: fix matrix connector specification compliance
Date: Sat, 16 Dec 2023 23:55:32 +0000
Message-ID: <274848.patch.8ec9a0500f71@nixpkgs.nixlore.dev>
In-Reply-To: <274848@nixpkgs.nixlore.dev>
References: <274848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274848/commits/8ec9a0500f714efaad74bfc64832820fcc71e2d8
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`opsdroid` is overzealous in the specification validation of some Matrix endpoints.

This cause breakage with alternative homeservers like conduit.rs.

Signed-off-by: Raito Bezarius <masterancpp@gmail.com>
---
 pkgs/applications/networking/opsdroid/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/networking/opsdroid/default.nix b/pkgs/applications/networking/opsdroid/default.nix
index 617a02a7ad77..640bd07d70f4 100644
--- a/pkgs/applications/networking/opsdroid/default.nix
+++ b/pkgs/applications/networking/opsdroid/default.nix
@@ -19,6 +19,14 @@ python3Packages.buildPythonPackage rec {
       url = "https://github.com/opsdroid/opsdroid/pull/2018/commits/802e7f3500b935bae21ee915c17efa6f512ad4f0.patch";
       hash = "sha256-ahE0FVgwxIM3HmF2WFChmBeyuPbhUyYyD/YPfcMmu9k=";
     })
+    #
+    # This patch makes opsdroid functional on spec compliant homeservers.
+    # https://github.com/opsdroid/opsdroid/pull/2017
+    (fetchpatch {
+      name = "matrix-connector-spec-compliance.patch";
+      url = "https://github.com/opsdroid/opsdroid/pull/2017/commits/d2aae1f6648daf6fbd7b33370506f57df1be6f06.patch";
+      hash = "sha256-QgoQdYx1vjYW+LW0nrPKTimb0wQdjrT9WUsQtKPypkA=";
+    })
   ];
 
   disabled = !python3Packages.isPy3k;
