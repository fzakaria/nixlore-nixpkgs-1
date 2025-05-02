From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] blender: update OptiX to match upstream
Date: Fri, 02 May 2025 22:46:18 +0000
Message-ID: <403769.patch.fd5cb1691354@nixpkgs.nixlore.dev>
In-Reply-To: <403769@nixpkgs.nixlore.dev>
References: <403769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403769/commits/fd5cb16913540f281429733c67a813697a9164a4
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Determining the current version of OptiX that upstream builds with is
somewhat non-trivial. In theory it is [read from the BuildBot
config][1], but I don’t know where that lives or how to view it. The
only way I know of to determine the version then is to inspect the
Blender BuildBot logs.

This change was determined by looking at the logs from the
`v440-code-daily-linux-x86_64` builder, `compile-gpu` step [logs][2],
where it had:

> -DOPTIX_ROOT_DIR:PATH=/home/blender/.devops/apps/NVIDIA-OptiX-SDK-7.4.0-linux64-x86_64

[1]: https://projects.blender.org/infrastructure/blender-devops/src/commit/56662c75c39809684055e1c3235ff07ddf8c26b4/buildbot/worker/blender/compile.py#L307
[2]: https://builder.blender.org/admin/#/builders/288/builds/523/steps/4/logs/stdio
---
 pkgs/by-name/bl/blender/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index ca84c9e972ed..62531b7ac2b9 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -105,9 +105,10 @@ let
   });
 
   optix = fetchzip {
-    # URL from https://gitlab.archlinux.org/archlinux/packaging/packages/blender/-/commit/333add667b43255dcb011215a2d2af48281e83cf#9b9baac1eb9b72790eef5540a1685306fc43fd6c_30_30
-    url = "https://developer.download.nvidia.com/redist/optix/v7.3/OptiX-7.3.0-Include.zip";
-    hash = "sha256-aMrp0Uff4c3ICRn4S6zedf6Q4Mc0/duBhKwKgYgMXVU=";
+    # Look at upstream Blender BuildBot logs to determine the current version,
+    # see Git blame here for historical details
+    url = "https://developer.download.nvidia.com/redist/optix/v7.4/OptiX-7.4.0-Include.zip";
+    hash = "sha256-ca08XetwaUYC9foeP5bff9kcDfuFgEzopvjspn2s8RY=";
   };
 in
 
