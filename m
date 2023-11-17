From: "Lily Foster" <lily@lily.flowers>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prefetch-yarn-deps: re-add git hash for fixup
Date: Fri, 17 Nov 2023 01:06:02 +0000
Message-ID: <267996.patch.4679e5e50751@nixpkgs.nixlore.dev>
In-Reply-To: <267996@nixpkgs.nixlore.dev>
References: <267996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267996/commits/4679e5e50751a07622eb05a782e8d98a0457973d
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d02eb2d0e5256c112dd61ce8ce590875ef2b1e2a)
---
 pkgs/build-support/node/fetch-yarn-deps/fixup.js | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index 8b91e7efa63f..732e569aba7b 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -21,6 +21,8 @@ const fixupYarnLock = async (lockContents, verbose) => {
 
 			if (verbose) console.log(`Rewriting URL ${url} for dependency ${dep}`)
 			pkg.resolved = urlToName(url)
+			if (hash)
+				pkg.resolved += `#${hash}`
 
 			return [dep, pkg]
 		})
