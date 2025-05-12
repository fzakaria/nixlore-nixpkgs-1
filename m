From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ci/eval: use xargs' native early termination feature
Date: Mon, 12 May 2025 16:27:55 +0000
Message-ID: <406495.patch.7a157099e9a9@nixpkgs.nixlore.dev>
In-Reply-To: <406495@nixpkgs.nixlore.dev>
References: <406495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406495/commits/7a157099e9a923bc59728539d97faccbb3ec54b1
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`xargs` terminates iteration if any of the spawned processes exits with
a status of 255, so let's use that instead of `kill $PPID`.

(Note: the `kill $PPID` behavior may be different between Linux and
macOS, but on the latter it doesn't abort all eval processes, instead
waiting for the others to complete.)
---
 ci/eval/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index e3f035e18d56..b851a2d0e9dd 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -111,10 +111,10 @@ let
         if (( exitCode != 0 )); then
           echo "Evaluation failed with exit code $exitCode"
           # This immediately halts all xargs processes
-          kill $PPID
+          exit 255
         elif [[ -s "$outputDir/stderr/$myChunk" ]]; then
           echo "Nixpkgs on $system evaluated with warnings, aborting"
-          kill $PPID
+          exit 255
         fi
       '';
     in
