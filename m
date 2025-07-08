From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] .mergify.yml: drop
Date: Tue, 08 Jul 2025 21:23:24 +0000
Message-ID: <423619.patch.07922847b137@nixpkgs.nixlore.dev>
In-Reply-To: <423619@nixpkgs.nixlore.dev>
References: <423619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423619/commits/07922847b13747cdf203b07c409f9cfdf8a2fc2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mergify configuration is outdated because job names have changed
significantly. Also the mergify experiment failed and we're on our way
towards GitHub merge queues, slowly but steadily.

Thus, we don't need that anymore.

(cherry picked from commit 08e67c744fb180f30326300daad37e8a57cdbacb)
---
 .mergify.yml | 21 ---------------------
 1 file changed, 21 deletions(-)
 delete mode 100644 .mergify.yml

diff --git a/.mergify.yml b/.mergify.yml
deleted file mode 100644
index 83791c36780c..000000000000
--- a/.mergify.yml
+++ /dev/null
@@ -1,21 +0,0 @@
-queue_rules:
-  # This rule is for https://docs.mergify.com/commands/queue/
-  # and can be triggered with: @mergifyio queue
-  - name: default
-    merge_conditions:
-      # all github action checks in this list are required to merge a pull request
-      - check-success=Attributes
-      - check-success=Check
-      - check-success=Outpaths (aarch64-darwin)
-      - check-success=Outpaths (aarch64-linux)
-      - check-success=Outpaths (x86_64-darwin)
-      - check-success=Outpaths (x86_64-linux)
-      - check-success=Process
-      - check-success=Request
-      - check-success=editorconfig-check
-      - check-success=label-pr
-      - check-success=nix-files-parseable-check
-      - check-success=nixfmt-check
-      - check-success=nixpkgs-vet
-    # queue up to 5 pull requests at a time
-    batch_size: 5
