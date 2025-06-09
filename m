From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] parallelMap: fix error message printing temporary function name.
Date: Mon, 09 Jun 2025 14:27:34 +0000
Message-ID: <415322.patch.b8b0629531e7@nixpkgs.nixlore.dev>
In-Reply-To: <415322@nixpkgs.nixlore.dev>
References: <415322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415322/commits/b8b0629531e77468d0850c2710516f235cbe659d
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The prevents the (often temporary) function name being printed when jobs inside parallelMap failed.
This was confusing and misleading.
---
 pkgs/build-support/setup-hooks/parallel.sh | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/parallel.sh b/pkgs/build-support/setup-hooks/parallel.sh
index a7c8330a0de1..b69eee3c10be 100644
--- a/pkgs/build-support/setup-hooks/parallel.sh
+++ b/pkgs/build-support/setup-hooks/parallel.sh
@@ -56,8 +56,7 @@ parallelRun() {
     # Wait for all workers to finish
     for pid in "${pids[@]}"; do
         if ! wait "$pid"; then
-            echo "A parallel job failed with exit code $? (check for errors above)" >&2
-            echo -e "Failing Command:\n  $@" >&2
+            echo "A parallel job failed. Check for errors above" >&2
             exit 1
         fi
     done
