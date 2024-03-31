From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] doc: Use lib.fileset
Date: Sun, 31 Mar 2024 07:00:43 +0000
Message-ID: <300428.patch.c4f0a5aaa19a@nixpkgs.nixlore.dev>
In-Reply-To: <300428@nixpkgs.nixlore.dev>
References: <300428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300428/commits/c4f0a5aaa19ad63512809325fd3842865752ffd1
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/doc/default.nix b/doc/default.nix
index 76aba1a03eaf..1214c49a6b6c 100644
--- a/doc/default.nix
+++ b/doc/default.nix
@@ -99,7 +99,10 @@ in pkgs.stdenv.mkDerivation {
     nixos-render-docs
   ];
 
-  src = ./.;
+  src = pkgs.lib.fileset.toSource {
+    root = ./.;
+    fileset = pkgs.lib.fileset.difference ./. (pkgs.lib.fileset.unions [ ./common.nix ./default.nix ./shell.nix ]);
+  };
 
   postPatch = ''
     ln -s ${optionsDoc.optionsJSON}/share/doc/nixos/options.json ./config-options.json
