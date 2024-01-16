From: "lassulus" <git@lassul.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/virtualisation: add support for podman pods
Date: Tue, 16 Jan 2024 21:58:34 +0000
Message-ID: <281403.patch.2c66935c1f03@nixpkgs.nixlore.dev>
In-Reply-To: <281403@nixpkgs.nixlore.dev>
References: <281403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281403/commits/2c66935c1f03295f013d392a954a0e8a14a71398
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/oci-containers.nix | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
index a4a40346f093..1754ec1ff5f5 100644
--- a/nixos/modules/virtualisation/oci-containers.nix
+++ b/nixos/modules/virtualisation/oci-containers.nix
@@ -238,6 +238,15 @@ let
             If this option is set to false, the container has to be started on-demand via its service.
           '';
         };
+
+        pod = mkOption {
+          type = types.nullOr types.str;
+          default = null;
+          description = lib.mdDoc ''
+            If backend podman is selected, this can be used to group the containers in pods.
+            take a look at #TODO insert link to manual here
+          '';
+        };
       };
     };
 
@@ -263,6 +272,9 @@ let
         ${optionalString (cfg.backend == "podman") ''
           rm -f /run/podman-${escapedName}.ctr-id
         ''}
+        ${optionalString (cfg.backend == "podman" && container.pod != null) ''
+          ${cfg.backend} pod create --name ${container.pod}
+        ''};
       '';
     };
   in {
@@ -288,6 +300,8 @@ let
       "--entrypoint=${escapeShellArg container.entrypoint}"
       ++ optional (container.hostname != null)
       "--hostname=${escapeShellArg container.hostname}"
+      ++ optional (cfg.backend == "podman" && container.pod != null)
+      "--pod ${container.pod}"
       ++ lib.optionals (cfg.backend == "podman") [
         "--cidfile=/run/podman-${escapedName}.ctr-id"
         "--cgroups=no-conmon"
