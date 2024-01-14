From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/gitlab: reduce memory usage
Date: Sun, 14 Jan 2024 13:18:34 +0000
Message-ID: <280932.patch.b0332b6e2b9d@nixpkgs.nixlore.dev>
In-Reply-To: <280932@nixpkgs.nixlore.dev>
References: <280932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280932/commits/b0332b6e2b9dabe25dfada0832741b02491eed2f
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Yaya <github@uwu.is>
---
 nixos/tests/gitlab.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/tests/gitlab.nix b/nixos/tests/gitlab.nix
index 8d3126425311..662e3f5e452e 100644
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
