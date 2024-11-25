From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/29] maintainers/scripts/update: add dependencies to nativeBuildInputs
Date: Mon, 25 Nov 2024 16:15:18 +0000
Message-ID: <359035.patch.ae68bd1f4e81@nixpkgs.nixlore.dev>
In-Reply-To: <359035@nixpkgs.nixlore.dev>
References: <359035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359035/commits/ae68bd1f4e81f11b988d93aaf20c38e0fea5f9df
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows update.nix to work with a pure shell.

(cherry picked from commit 3d38ecca0ceadf29599b892ac556fb6602ca1892)
---
 maintainers/scripts/update.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/maintainers/scripts/update.nix b/maintainers/scripts/update.nix
index 330fc5adf701..3af728d46ea4 100644
--- a/maintainers/scripts/update.nix
+++ b/maintainers/scripts/update.nix
@@ -231,4 +231,5 @@ in pkgs.stdenv.mkDerivation {
     unset shellHook # do not contaminate nested shells
     exec ${pkgs.python3.interpreter} ${./update.py} ${builtins.concatStringsSep " " args}
   '';
+  nativeBuildInputs = [ pkgs.git pkgs.nix pkgs.cacert ];
 }
