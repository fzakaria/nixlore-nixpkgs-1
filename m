From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] workflows/labels: fix approved-by-maintainer label
Date: Tue, 17 Jun 2025 08:56:24 +0000
Message-ID: <417478.patch.30a3b46d642a@nixpkgs.nixlore.dev>
In-Reply-To: <417478@nixpkgs.nixlore.dev>
References: <417478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417478/commits/30a3b46d642a19484f24c2f5f730e15593f4778a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to a type mismatch, maintainer approvals were never counted as such.
The API returns integers for the user IDs, but the JSON file has strings
as object keys.

(cherry picked from commit 25a0ee08173d87388d07af6fda634164b848c0d5)
---
 .github/workflows/labels.yml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/.github/workflows/labels.yml b/.github/workflows/labels.yml
index a694f3b1c1ac..37eb51abdecd 100644
--- a/.github/workflows/labels.yml
+++ b/.github/workflows/labels.yml
@@ -166,7 +166,7 @@ jobs:
 
                   const maintainers = new Set(Object.keys(
                     JSON.parse(await readFile(`${pull_request.number}/maintainers.json`, 'utf-8'))
-                  ))
+                  ).map(m => Number.parseInt(m, 10)))
 
                   // And the labels that should be there
                   const after = JSON.parse(await readFile(`${pull_request.number}/changed-paths.json`, 'utf-8')).labels
