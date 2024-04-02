From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gitlab: reduce memory usage
Date: Tue, 02 Apr 2024 05:30:44 +0000
Message-ID: <300871.patch.968876b440ae@nixpkgs.nixlore.dev>
In-Reply-To: <300871@nixpkgs.nixlore.dev>
References: <300871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300871/commits/968876b440aef97ebd0ece876e0169bf8a7ede76
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Yaya <github@uwu.is>
(cherry picked from commit 718026ea6d9a7fa7e17590204c71eb4bd162b5d2)
---
 nixos/tests/gitlab.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index c4d69a56c93a..52fe588930df 100644
--- a/nixos/tests/gitlab.nix
+++ b/nixos/tests/gitlab.nix
@@ -89,6 +89,10 @@ in {
           dbFile = pkgs.writeText "dbsecret" "we2quaeZ";
           jwsFile = pkgs.runCommand "oidcKeyBase" {} "${pkgs.openssl}/bin/openssl genrsa 2048 > $out";
         };
+
+        # reduce memory usage
+        sidekiq.concurrency = 1;
+        puma.workers = 2;
       };
     };
   };
