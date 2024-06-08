From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] beetsPackages.extrafiles: mark as broken
Date: Sat, 08 Jun 2024 18:22:45 +0000
Message-ID: <318334.patch.3bfa4f50e3b8@nixpkgs.nixlore.dev>
In-Reply-To: <318334@nixpkgs.nixlore.dev>
References: <318334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318334/commits/3bfa4f50e3b8b80ede4d632c2e58d69cbdfb4079
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/audio/beets/plugins/extrafiles.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/audio/beets/plugins/extrafiles.nix b/pkgs/tools/audio/beets/plugins/extrafiles.nix
index 80c51dcde522..02ac96c2bb40 100644
--- a/pkgs/tools/audio/beets/plugins/extrafiles.nix
+++ b/pkgs/tools/audio/beets/plugins/extrafiles.nix
@@ -33,5 +33,7 @@ python3Packages.buildPythonApplication {
     description = "A plugin for beets that copies additional files and directories during the import process";
     license = lib.licenses.mit;
     inherit (beets.meta) platforms;
+    # Upstream hasn't had commits since 2020, build is broken since beets 2.0.0
+    broken = true;
   };
 }
