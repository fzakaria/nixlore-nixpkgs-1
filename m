From: "Silvan Mosberger" <silvan.mosberger@tweag.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ci/eval: Fail on non-empty stderr
Date: Fri, 14 Feb 2025 17:04:52 +0000
Message-ID: <382099.patch.dccd2b762c18@nixpkgs.nixlore.dev>
In-Reply-To: <382099@nixpkgs.nixlore.dev>
References: <382099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382099/commits/dccd2b762c18fa071962c6be39be0dad4a7ee75f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like the channel eval requires.

(cherry picked from commit 7c62a764b4872d6a1de0bb564d9dd8d9b1a2ac56)
---
 ci/eval/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index fe4a8027383f..377582b96068 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -113,6 +113,9 @@ let
           echo "Evaluation failed with exit code $exitCode"
           # This immediately halts all xargs processes
           kill $PPID
+        elif [[ -s "$outputDir/stderr/$myChunk" ]]; then
+          echo "Nixpkgs on $system evaluated with warnings, aborting"
+          kill $PPID
         fi
       '';
     in
