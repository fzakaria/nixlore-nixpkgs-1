From: "Joshua Park" <123624726+joshprk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] command-not-found: fix fish db does not exist error
Date: Tue, 20 May 2025 00:55:45 +0000
Message-ID: <408910.patch.b366e29b31a0@nixpkgs.nixlore.dev>
In-Reply-To: <408910@nixpkgs.nixlore.dev>
References: <408910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408910/commits/b366e29b31a0cd5ebe8da47ec1b5f4f50ef82b51
X-GitHub-Login: joshprk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../command-not-found/command-not-found.nix     | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/nixos/modules/programs/command-not-found/command-not-found.nix b/nixos/modules/programs/command-not-found/command-not-found.nix
index 47c5e0de3f8b..29e0e3f6fb83 100644
--- a/nixos/modules/programs/command-not-found/command-not-found.nix
+++ b/nixos/modules/programs/command-not-found/command-not-found.nix
@@ -95,6 +95,23 @@ in
       }
     '';
 
+    programs.fish.interactiveShellInit = ''
+      function fish_command_not_found
+        set p "${commandNotFound}/bin/command-not-found"
+        if test -x $p -a -f "${cfg.dbPath}"
+          $p $argv
+          if test $status -eq 126
+              $argv
+          else
+              return 127
+          end
+        else
+          echo "$argv[1]: command not found" >&2
+          return 127
+        end
+      end
+    '';
+
     environment.systemPackages = [ commandNotFound ];
   };
 
