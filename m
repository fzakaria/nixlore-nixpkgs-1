From: "Cheng Shao" <terrorjack@type.dance>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab-runner: add dockerHost module option
Date: Mon, 06 Jan 2025 15:53:14 +0000
Message-ID: <371480.patch.bc9d80d5c10d@nixpkgs.nixlore.dev>
In-Reply-To: <371480@nixpkgs.nixlore.dev>
References: <371480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371480/commits/bc9d80d5c10df89aa8eb82d3443e1d8babf20980
X-GitHub-Login: TerrorJack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds the services.gitlab-runner.services.<name>.dockerHost
module option which allows overriding the docker socket for the docker
executor, useful for using rootless podman instead of docker for
running gitlab-runner.
---
 .../continuous-integration/gitlab-runner.nix         | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
index 895ba66e7ea0..7335e8725059 100644
--- a/nixos/modules/services/continuous-integration/gitlab-runner.nix
+++ b/nixos/modules/services/continuous-integration/gitlab-runner.nix
@@ -186,6 +186,10 @@ let
                           ) "dockerImage option is required for ${service.executor} executor (${name})"
                         );
                         [ "--docker-image ${service.dockerImage}" ]
+                        ++ [
+                          "--docker-host"
+                          service.dockerHost
+                        ]
                         ++ optional service.dockerDisableCache "--docker-disable-cache"
                         ++ optional service.dockerPrivileged "--docker-privileged"
                         ++ map (v: "--docker-volumes ${escapeShellArg v}") service.dockerVolumes
@@ -475,6 +479,14 @@ in
                 Overwrite the URL for the GitLab instance. Used if the Runner can’t connect to GitLab on the URL GitLab exposes itself.
               '';
             };
+            dockerHost = mkOption {
+              type = types.str;
+              default = "unix:///var/run/docker.sock";
+              example = "unix:///run/user/1000/podman/podman.sock";
+              description = ''
+                The docker socket address. Useful for using rootless podman to run the docker executor.
+              '';
+            };
             dockerImage = mkOption {
               type = types.nullOr types.str;
               default = null;
