From: =?utf-8?q?Janne_He=C3=9F?= <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] ci: Label 10.rebuild-*-stdenv (#369102)
Date: Wed, 01 Jan 2025 09:50:08 +0000
Message-ID: <369914.patch.db5a0ad7746e@nixpkgs.nixlore.dev>
In-Reply-To: <369914@nixpkgs.nixlore.dev>
References: <369914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369914/commits/db5a0ad7746e5d07aafa4a262ff1bf49858a4a1e
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently ofborg does this, but there is actually no real reason this
shouldn't be done by CI

(cherry picked from commit 6d96c9a21e56eefbf7d6e9890fa2905daad5c1be)
---
 ci/eval/compare/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/ci/eval/compare/default.nix b/ci/eval/compare/default.nix
index 4f3b943a5a13..cfcdd3c1a217 100644
--- a/ci/eval/compare/default.nix
+++ b/ci/eval/compare/default.nix
@@ -96,7 +96,12 @@ let
           rebuildsByKernel
           rebuildCountByKernel
           ;
-        labels = getLabels rebuildCountByKernel;
+        labels =
+          (getLabels rebuildCountByKernel)
+          # Adds "10.rebuild-*-stdenv" label if the "stdenv" attribute was changed
+          ++ lib.mapAttrsToList (kernel: _: "10.rebuild-${kernel}-stdenv") (
+            lib.filterAttrs (_: kernelRebuilds: kernelRebuilds ? "stdenv") rebuildsByKernel
+          );
       }
     );
 in
