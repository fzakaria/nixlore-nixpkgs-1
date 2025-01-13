From: "Julien Moutinho" <julm+nixpkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/public-inbox: fix test by creating Git repositories
Date: Mon, 13 Jan 2025 18:34:48 +0000
Message-ID: <373522.patch.f5a78d3badcf@nixpkgs.nixlore.dev>
In-Reply-To: <373522@nixpkgs.nixlore.dev>
References: <373522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373522/commits/f5a78d3badcf804c6b972be1c3318c64fbeb0de3
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previously in https://github.com/NixOS/nixpkgs/pull/308740
`BindReadOnlyPaths=` was fixed, but remained mounting non-existing Git repositories:

vm-test-run-public-inbox> machine # [   19.503051] (ox-httpd)[1489]:
public-inbox-httpd.service: Failed to set up mount namespacing:
/var/lib/gitolite/repositories/user/repo1.git: No such file or directory
---
 nixos/tests/public-inbox.nix | 46 ++++++++++++++++--------------------
 1 file changed, 21 insertions(+), 25 deletions(-)

diff --git a/nixos/tests/public-inbox.nix b/nixos/tests/public-inbox.nix
index 36f67b09a4c6..bbb20bd3c29f 100644
--- a/nixos/tests/public-inbox.nix
+++ b/nixos/tests/public-inbox.nix
@@ -9,6 +9,13 @@ import ./make-test-python.nix (
         -subj '/CN=machine.${domain}'
       install -D -t $out key.pem cert.pem
     '';
+
+    # Git repositories paths in Gitolite.
+    # Here only their baseNameOf is used for configuring public-inbox inboxes.
+    gitRepositories = [
+      "user/repo1"
+      "user/repo2"
+    ];
   in
   {
     name = "public-inbox";
@@ -23,13 +30,7 @@ import ./make-test-python.nix (
         ...
       }:
       let
-        inherit (config.services) gitolite public-inbox;
-        # Git repositories paths in Gitolite.
-        # Only their baseNameOf is used for configuring public-inbox.
-        repositories = [
-          "user/repo1"
-          "user/repo2"
-        ];
+        inherit (config.services) public-inbox;
       in
       {
         virtualisation.diskSize = 1 * 1024;
@@ -80,7 +81,7 @@ import ./make-test-python.nix (
           };
           inboxes =
             lib.recursiveUpdate
-              (lib.genAttrs (map baseNameOf repositories) (repo: {
+              (lib.genAttrs (map baseNameOf gitRepositories) (repo: {
                 address = [
                   # Routed to the "public-inbox:" transport in services.postfix.transport
                   "${repo}@${domain}"
@@ -104,24 +105,15 @@ import ./make-test-python.nix (
               };
           settings.coderepo = lib.listToAttrs (
             map (
-              path:
-              lib.nameValuePair (baseNameOf path) {
-                dir = "/var/lib/gitolite/repositories/${path}.git";
-                cgitUrl = "https://git.${domain}/${path}.git";
+              repositoryName:
+              lib.nameValuePair (baseNameOf repositoryName) {
+                dir = "/var/lib/public-inbox/repositories/${repositoryName}.git";
+                cgitUrl = "https://git.${domain}/${repositoryName}.git";
               }
-            ) repositories
+            ) gitRepositories
           );
         };
 
-        # Use gitolite to store Git repositories listed in coderepo entries
-        services.gitolite = {
-          enable = true;
-          adminPubkey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJmoTOQnGqX+//us5oye8UuE+tQBx9QEM7PN13jrwgqY root@localhost";
-        };
-        systemd.services.public-inbox-httpd = {
-          serviceConfig.SupplementaryGroups = [ gitolite.group ];
-        };
-
         # Use nginx as a reverse proxy for public-inbox-httpd
         services.nginx = {
           enable = true;
@@ -181,6 +173,7 @@ import ./make-test-python.nix (
         };
 
         environment.systemPackages = [
+          pkgs.gitMinimal
           pkgs.mailutils
           pkgs.openssl
         ];
@@ -189,12 +182,15 @@ import ./make-test-python.nix (
 
     testScript = ''
       start_all()
+
       machine.wait_for_unit("multi-user.target")
       machine.wait_for_unit("public-inbox-init.service")
 
-      # Very basic check that Gitolite can work;
-      # Gitolite is not needed for the rest of this testScript
-      machine.wait_for_unit("gitolite-init.service")
+      machine.succeed(
+        ${lib.concatMapStrings (repositoryName: ''
+          "sudo -u public-inbox git init --bare -b main /var/lib/public-inbox/repositories/${repositoryName}.git",
+        '') gitRepositories}
+      )
 
       # List inboxes through public-inbox-httpd
       machine.wait_for_unit("nginx.service")
