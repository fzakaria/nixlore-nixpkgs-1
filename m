From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] github/workflows/eval: limit number of packages in markdown
Date: Mon, 02 Dec 2024 18:09:43 +0000
Message-ID: <361168.patch.bd1bcde2ecc0@nixpkgs.nixlore.dev>
In-Reply-To: <361168@nixpkgs.nixlore.dev>
References: <361168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361168/commits/bd1bcde2ecc01fe0fc3a42e8b8a93187165ed471
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8b7ed6e105f377e01f5da3c3a022b65d3b03a023)
---
 ci/eval/default.nix              |  6 +-----
 ci/eval/generate-step-summary.jq | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 5 deletions(-)
 create mode 100644 ci/eval/generate-step-summary.jq

diff --git a/ci/eval/default.nix b/ci/eval/default.nix
index 775b259bfa87..ef107d4ce517 100644
--- a/ci/eval/default.nix
+++ b/ci/eval/default.nix
@@ -261,11 +261,7 @@ let
           --slurpfile after ${afterResultDir}/outpaths.json \
           > $out/changed-paths.json
 
-        jq -r '
-        "## Added\n" + (.attrdiff.added | map("- \(. )") | join("\n")) + "\n" +
-        "## Removed\n" + (.attrdiff.removed | map("- \(. )") | join("\n")) + "\n" +
-        "## Changed\n" + (.attrdiff.changed | map("- \(. )") | join("\n")) + "\n"
-        ' < $out/changed-paths.json > $out/step-summary.md
+        jq -r -f ${./generate-step-summary.jq} < $out/changed-paths.json > $out/step-summary.md
         # TODO: Compare eval stats
       '';
 
diff --git a/ci/eval/generate-step-summary.jq b/ci/eval/generate-step-summary.jq
new file mode 100644
index 000000000000..f76ea15e365f
--- /dev/null
+++ b/ci/eval/generate-step-summary.jq
@@ -0,0 +1,14 @@
+def truncate(xs; n):
+  if xs | length > n then xs[:n] + ["..."]
+  else xs
+  end;
+
+def itemize_packages(xs):
+  truncate(xs; 3000) | map("- \(. )") | join("\n");
+
+def section(title; xs):
+  "## " + title + " (" + (xs | length | tostring) + ")\n" + itemize_packages(xs);
+
+section("Added"; .attrdiff.added) + "\n\n" +
+section("Removed"; .attrdiff.removed) + "\n\n" +
+section("Changed"; .attrdiff.changed)
