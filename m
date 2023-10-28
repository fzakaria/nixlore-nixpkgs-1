From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] endgame-singularity: add "mainProgram"
Date: Sat, 28 Oct 2023 11:26:32 +0000
Message-ID: <263946.patch.1c82965b062c@nixpkgs.nixlore.dev>
In-Reply-To: <263946@nixpkgs.nixlore.dev>
References: <263946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263946/commits/1c82965b062c2ea39f52c19dfc50be6fe17565e7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Withtout the change `nix run` fails to run the game:

    $ nix run -f. endgame-singularity
    error: unable to execute '...-endgame-singularity-1.00/bin/endgame-singularity': No such file or directory
---
 pkgs/games/endgame-singularity/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/endgame-singularity/default.nix b/pkgs/games/endgame-singularity/default.nix
index ceb3d74816a0..57766c2e8446 100644
--- a/pkgs/games/endgame-singularity/default.nix
+++ b/pkgs/games/endgame-singularity/default.nix
@@ -54,6 +54,7 @@ python3.pkgs.buildPythonApplication rec {
       free # earth images from NASA, some fonts
       cc0 # cick0.wav
     ];
+    mainProgram = "singularity";
     maintainers = with lib.maintainers; [ fgaz ];
   };
 }
