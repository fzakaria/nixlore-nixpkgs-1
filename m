From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] github/workflows/eval: add nixos package search links and wrap sections in a summary list
Date: Mon, 02 Dec 2024 18:09:44 +0000
Message-ID: <361168.patch.7ea19651d660@nixpkgs.nixlore.dev>
In-Reply-To: <361168@nixpkgs.nixlore.dev>
References: <361168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361168/commits/7ea19651d6607742efc31eab9a35e9558f2699b4
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 006691de3c82d0a0701f66242afc674ba3d9a89b)
---
 ci/eval/generate-step-summary.jq | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/ci/eval/generate-step-summary.jq b/ci/eval/generate-step-summary.jq
index f76ea15e365f..28597eaec371 100644
--- a/ci/eval/generate-step-summary.jq
+++ b/ci/eval/generate-step-summary.jq
@@ -4,11 +4,12 @@ def truncate(xs; n):
   end;
 
 def itemize_packages(xs):
-  truncate(xs; 3000) | map("- \(. )") | join("\n");
+  # we truncate the list to stay below the GitHub limit of 1MB per step summary.
+  truncate(xs; 3000) | map("- [\(.)](https://search.nixos.org/packages?channel=unstable&show=\(.)&from=0&size=50&sort=relevance&type=packages&query=\(.))") | join("\n");
 
 def section(title; xs):
-  "## " + title + " (" + (xs | length | tostring) + ")\n" + itemize_packages(xs);
+  "<details> <summary>" + title + " (" + (xs | length | tostring) + ")</summary>\n\n" + itemize_packages(xs) + "</details>";
 
-section("Added"; .attrdiff.added) + "\n\n" +
-section("Removed"; .attrdiff.removed) + "\n\n" +
-section("Changed"; .attrdiff.changed)
+section("Added packages"; .attrdiff.added) + "\n\n" +
+section("Removed packages"; .attrdiff.removed) + "\n\n" +
+section("Changed packages"; .attrdiff.changed)
