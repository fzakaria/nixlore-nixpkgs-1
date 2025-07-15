From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ci/github-script: allow running without dry mode
Date: Tue, 15 Jul 2025 12:58:05 +0000
Message-ID: <425415.patch.1f03cc9d69b2@nixpkgs.nixlore.dev>
In-Reply-To: <425415@nixpkgs.nixlore.dev>
References: <425415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425415/commits/1f03cc9d69b23efb81faf6e3e8de651f6b43473d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d71b8c3680b5eb0a2cfcacc1972b37dd051ff028)
---
 ci/github-script/run | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/ci/github-script/run b/ci/github-script/run
index 8241da429eeb..cbf3ea9315e0 100755
--- a/ci/github-script/run
+++ b/ci/github-script/run
@@ -6,7 +6,7 @@ import { join } from 'node:path'
 import { program } from 'commander'
 import { getOctokit } from '@actions/github'
 
-async function run(action, owner, repo, pull_number) {
+async function run(action, owner, repo, pull_number, dry) {
   const token = execSync('gh auth token', { encoding: 'utf-8' }).trim()
 
   const github = getOctokit(token)
@@ -45,7 +45,7 @@ async function run(action, owner, repo, pull_number) {
           process.exitCode = 1
         },
       },
-      dry: true,
+      dry,
     })
   } finally {
     rmSync(tmp, { recursive: true })
@@ -58,9 +58,10 @@ program
   .argument('<owner>', 'Owner of the GitHub repository to label (Example: NixOS)')
   .argument('<repo>', 'Name of the GitHub repository to label (Example: nixpkgs)')
   .argument('[pr]', 'Number of the Pull Request to label')
-  .action(async (owner, repo, pr) => {
+  .option('--no-dry', 'Make actual modifications')
+  .action(async (owner, repo, pr, options) => {
     const labels = (await import('./labels.js')).default
-    run(labels, owner, repo, pr)
+    run(labels, owner, repo, pr, options.dry)
   })
 
 await program.parse()
