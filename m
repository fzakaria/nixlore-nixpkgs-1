From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] devmode: rename build-and-copy -> build-and-link
Date: Thu, 22 May 2025 13:19:42 +0000
Message-ID: <409766.patch.43a387390804@nixpkgs.nixlore.dev>
In-Reply-To: <409766@nixpkgs.nixlore.dev>
References: <409766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409766/commits/43a387390804aaebcac5ac044fdb7cea6416ee7b
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devmode/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/devmode/package.nix b/pkgs/by-name/de/devmode/package.nix
index bd46a70e522f..07357ba9a06a 100644
--- a/pkgs/by-name/de/devmode/package.nix
+++ b/pkgs/by-name/de/devmode/package.nix
@@ -29,7 +29,7 @@ let
     EOF
   '';
 
-  build-and-copy = writeShellScriptBin "build-and-copy" ''
+  build-and-link = writeShellScriptBin "build-and-link" ''
     set -euxo pipefail
 
     set +e
@@ -54,7 +54,7 @@ let
       --shell=none \
       --restart \
       --print-events \
-      ${lib.getExe build-and-copy}
+      ${lib.getExe build-and-link}
   '';
 
   # https://crates.io/crates/live-server
