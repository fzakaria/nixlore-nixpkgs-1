From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/tests: Use new OpenSSH options
Date: Fri, 31 May 2024 10:07:24 +0000
Message-ID: <316111.patch.e1cf8ff9f839@nixpkgs.nixlore.dev>
In-Reply-To: <316111@nixpkgs.nixlore.dev>
References: <316111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316111/commits/e1cf8ff9f839e2850172bf6d2c616bd4a807d78e
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/forgejo.nix  |  9 ++++-----
 nixos/tests/gitolite.nix | 13 ++++++-------
 nixos/tests/sanoid.nix   |  8 ++++----
 3 files changed, 14 insertions(+), 16 deletions(-)

diff --git a/nixos/tests/forgejo.nix b/nixos/tests/forgejo.nix
index c5bf8e32524c..bf8dde51ce5e 100644
--- a/nixos/tests/forgejo.nix
+++ b/nixos/tests/forgejo.nix
@@ -101,11 +101,10 @@ let
             init.defaultBranch = "main";
           };
         };
-        programs.ssh.extraConfig = ''
-          Host *
-            StrictHostKeyChecking no
-            IdentityFile ~/.ssh/privk
-        '';
+        programs.ssh.hostSettings."*" = {
+          StrictHostKeyChecking = false;
+          IdentityFile = "~/.ssh/privk";
+        };
       };
     };
 
diff --git a/nixos/tests/gitolite.nix b/nixos/tests/gitolite.nix
index 9b3af59e4fbd..02d2102e18d4 100644
--- a/nixos/tests/gitolite.nix
+++ b/nixos/tests/gitolite.nix
@@ -71,13 +71,12 @@ in
       { pkgs, ... }:
       {
         environment.systemPackages = [ pkgs.git ];
-        programs.ssh.extraConfig = ''
-          Host *
-            UserKnownHostsFile /dev/null
-            StrictHostKeyChecking no
-            # there's nobody around that can input password
-            PreferredAuthentications publickey
-        '';
+        programs.ssh.hostSettings."*" = {
+          UserKnownHostsFile = "/dev/null";
+          StrictHostKeyChecking = false;
+          # there's nobody around that can input password
+          PreferredAuthentications = "publickey";
+        };
         users.users.alice = { isNormalUser = true; };
         users.users.bob = { isNormalUser = true; };
       };
diff --git a/nixos/tests/sanoid.nix b/nixos/tests/sanoid.nix
index 1575634e6284..559c2264a3a2 100644
--- a/nixos/tests/sanoid.nix
+++ b/nixos/tests/sanoid.nix
@@ -18,10 +18,10 @@ in {
       imports = [ commonConfig ];
       networking.hostId = "daa82e91";
 
-      programs.ssh.extraConfig = ''
-        UserKnownHostsFile=/dev/null
-        StrictHostKeyChecking=no
-      '';
+      programs.ssh.hostSettings."*" = {
+        UserKnownHostsFile = "/dev/null";
+        StrictHostKeyChecking = false;
+      };
 
       services.sanoid = {
         enable = true;
