From: "Guillaume Maudoux" <guillaume.maudoux@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/40] bazel_7: restrict USER hack to darwin
Date: Tue, 02 Jan 2024 08:19:55 +0000
Message-ID: <278226.patch.d7b5ad213daa@nixpkgs.nixlore.dev>
In-Reply-To: <278226@nixpkgs.nixlore.dev>
References: <278226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278226/commits/d7b5ad213daae608e9a57395769e3e5dcfda215b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 03f458b351e77aa57ec2478dfff2e091ede0acd6)
---
 .../tools/build-managers/bazel/bazel_7/default.nix           | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
index 450c00239c14..06f70bea5d39 100644
--- a/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
+++ b/pkgs/development/tools/build-managers/bazel/bazel_7/default.nix
@@ -307,12 +307,13 @@ stdenv.mkDerivation rec {
           ''
             # Bazel needs a real home for self-extraction and internal cache
             export HOME=$(mktemp -d)
-            export USER=$(basename $HOME)
 
             ${# Concurrent bazel invocations have the same workspace path.
-              # On darwin, for some reason, it means they accessing and corrupting the same execroot.
+              # On darwin, for some reason, it means they access and corrupt the same execroot.
               # Having a different workspace path ensures we use different execroots.
+              # A different user seems to be enough for a different bazel cache root.
               lib.optionalString isDarwin ''
+                export USER=$(basename $HOME)
                 # cd $(mktemp --tmpdir=. -d)
               ''
             }
