From: "Rane" <rane+git@junkyard.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab-runner: add dockerNetworkMode setting
Date: Sat, 15 Mar 2025 06:45:12 +0000
Message-ID: <390032.patch.47cda613ca38@nixpkgs.nixlore.dev>
In-Reply-To: <390032@nixpkgs.nixlore.dev>
References: <390032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390032/commits/47cda613ca38ea70341469b85ea7b5f917c26903
X-GitHub-Login: digitalrane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/continuous-integration/gitlab-runner.nix    | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index 895ba66e7ea0..55678d3d1bd3 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -188,6 +188,7 @@ let
                         [ "--docker-image ${service.dockerImage}" ]
                         ++ optional service.dockerDisableCache "--docker-disable-cache"
                         ++ optional service.dockerPrivileged "--docker-privileged"
+                        ++ optional (service.dockerNetworkMode != null) "--docker-network-mode ${service.dockerNetworkMode}"
                         ++ map (v: "--docker-volumes ${escapeShellArg v}") service.dockerVolumes
                         ++ map (v: "--docker-extra-hosts ${escapeShellArg v}") service.dockerExtraHosts
                         ++ map (v: "--docker-allowed-images ${escapeShellArg v}") service.dockerAllowedImages
@@ -482,6 +483,14 @@ in
                 Docker image to be used.
               '';
             };
+            dockerNetworkMode = mkOption {
+              type = types.nullOr types.str;
+              default = null;
+              example = "host";
+              description = ''
+                Docker network mode to use.
+              '';
+            };
             dockerVolumes = mkOption {
               type = types.listOf types.str;
               default = [ ];
