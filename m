From: =?utf-8?q?L=C3=A9o_Gaspard?= <leo@gaspard.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] avoid remembering /nix/var/nix if a desync literally never built fine
Date: Wed, 26 Feb 2025 01:37:57 +0000
Message-ID: <385143.patch.9a18d01f4851@nixpkgs.nixlore.dev>
In-Reply-To: <385143@nixpkgs.nixlore.dev>
References: <385143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385143/commits/9a18d01f4851eb3f7fbd3f9348272b5ef3fec184
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/tasks/auto-upgrade.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
index 65aeea1780ec..e2cff9d7ea79 100644
--- a/nixos/modules/tasks/auto-upgrade.nix
+++ b/nixos/modules/tasks/auto-upgrade.nix
@@ -38,7 +38,7 @@ let
       in
       ''
 
-        # Upgrade ${file}
+        echo "Trying to upgrade ${file}"
         # There is no overlay nor configuration in the imports below.
         # This is expected, as it evaluates the nixos configuration in exactly
         # the same way as `nixos-rebuild` would have.
@@ -479,13 +479,18 @@ in
                       exit 1
                     ''}
 
-                    # Write the result in `$out` if this passed
-                    cat - > "$out" <<EOF
+                    if readlink -f ${lib.strings.escapeShellArg config.path} | grep -E '^/nix/store/'; then
+                      # Write the result in `$out` if this passed
+                      cat - > "$out" <<EOF
                     {
                       desyncAge = ${toString (config.desyncAge + 1)};
-                      path = builtins.toPath ${lib.strings.escapeNixString (config.path)};
+                      path = builtins.toPath ${lib.strings.escapeNixString config.path};
                     }
                     EOF
+                    else
+                      echo "No known-good desync version, please rollback to a channel that builds fine and retry" >&2
+                      exit 1
+                    fi
                   '';
                 };
             }
