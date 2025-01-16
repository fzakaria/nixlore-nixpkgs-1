From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nix: add option to preface remote machines with a comment
Date: Thu, 16 Jan 2025 18:55:19 +0000
Message-ID: <374360.patch.9ca862239656@nixpkgs.nixlore.dev>
In-Reply-To: <374360@nixpkgs.nixlore.dev>
References: <374360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374360/commits/9ca8622396561e0f6e55c6fe3f9b5ac23d020b1b
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently ran into an issue where I wasn't able to use the DNS hostname of a
machine inside the /etc/nix/machines file. Nothing to do with NixOS or Nix
itself, just a weird networking setup I was in. This meant I had to use the
plain IPv4 and IPv6 addresses of those machines in these files.

I still like to have some reference to what these machines are, so I've always
put a comment above the remote machine line with the DNS name of the machine,
and then use the hostName option for the IP address.

This adds the nix.buildMachines.*.comment option. Allows us to do the following.

    {
      nix.buildMachines = [
        {
          protocol = "ssh-ng";
          sshUser = "nixbld";
          hostName = "192.168.0.222";
          comment = "Some very powerful machine in Belgium";
        }
      ];
    }

Which would result in the following /etc/nix/machines entry.

    # Some very powerful machine in Belgium
    ssh-ng://nixbld@192.168.0.222 - - 1 1 - - -
---
 nixos/modules/config/nix-remote-build.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
index 4786fef31d06..fe577fbc518b 100644
--- a/nixos/modules/config/nix-remote-build.nix
+++ b/nixos/modules/config/nix-remote-build.nix
@@ -31,7 +31,7 @@ let
 
   buildMachinesText = concatMapStrings (
     machine:
-    (concatStringsSep " " (
+    ((optionalString (machine.comment != null) "# ${machine.comment}\n") + concatStringsSep " " (
       [
         "${optionalString (machine.protocol != null) "${machine.protocol}://"}${
           optionalString (machine.sshUser != null) "${machine.sshUser}@"
@@ -201,6 +201,15 @@ in
                   If null, SSH will use its regular known-hosts file when connecting.
                 '';
               };
+              comment = mkOption {
+                type = types.nullOr types.str;
+                default = null;
+                example = "This is a powerful builder located in Belgium";
+                description = ''
+                  A comment to describe the builder. Could be useful for noting the full
+                  DNS name of a machine, and using an IP address as hostName.
+                '';
+              };
             };
           }
         );
