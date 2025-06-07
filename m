From: "DaveVED" <dave.w.dennis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] chore: init tests
Date: Sat, 07 Jun 2025 20:07:53 +0000
Message-ID: <414837.patch.0722583b65a0@nixpkgs.nixlore.dev>
In-Reply-To: <414837@nixpkgs.nixlore.dev>
References: <414837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414837/commits/0722583b65a0ada68bbcd93fdf97c876a5763526
X-GitHub-Login: 0xdsqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node/fetch-bun-deps/fixup.js              | 78 +++++++++----------
 .../node/fetch-bun-deps/tests/bun-init.lock   | 25 ++++++
 .../node/fetch-bun-deps/tests/default.nix     |  5 ++
 3 files changed, 67 insertions(+), 41 deletions(-)
 create mode 100644 pkgs/build-support/node/fetch-bun-deps/tests/bun-init.lock

diff --git a/pkgs/build-support/node/fetch-bun-deps/fixup.js b/pkgs/build-support/node/fetch-bun-deps/fixup.js
index 023cdf37f843..f7a93448c620 100755
--- a/pkgs/build-support/node/fetch-bun-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-bun-deps/fixup.js
@@ -6,6 +6,14 @@ const process = require('process')
 const { urlToName, stripJsonComments } = require('./common.js')
 const { parseBunLock } = require('./parser.js')
 
+const inferNpmUrl = (nameVersion) => {
+	const parts = nameVersion.split('@').filter(Boolean)
+	const version = parts.pop()
+	const name = parts.join('@')
+	const filename = name.startsWith('@') ? name.replace('/', '%2f') : name
+	return `https://registry.npmjs.org/${name}/-/${filename}-${version}.tgz`
+}
+
 const fixupBunLock = async (lockContents, verbose) => {
 	const lockData = parseBunLock(lockContents, stripJsonComments)
 
@@ -13,70 +21,63 @@ const fixupBunLock = async (lockContents, verbose) => {
 		throw new Error('Invalid bun.lock format: missing "packages" property')
 	}
 
-	// Modify the packages section to use local paths
 	const fixedPackages = {}
 
 	for (const [name, details] of Object.entries(lockData.packages)) {
-		// Handle non-array entries (typically workspace references)
 		if (!Array.isArray(details)) {
 			if (verbose) console.warn(`Skipping non-array format for ${name}: ${JSON.stringify(details)}`)
 			fixedPackages[name] = details
 			continue
 		}
 
-		const [nameVersion, url, metadata, integrity] = details
+		let [nameVersion, url, metadata, integrity] = details
+		const newDetails = [...details]
 
-		// Skip workspace packages
-		if (url && typeof url === 'string' && url.startsWith('workspace:')) {
+		// workspace:
+		if (url?.startsWith('workspace:')) {
 			if (verbose) console.log(`Preserving workspace package: ${name} (${url})`)
 			fixedPackages[name] = details
 			continue
 		}
 
-		// Handle file dependencies
-		if (url && typeof url === 'string' && url.startsWith('file:')) {
+		// file:
+		if (url?.startsWith('file:')) {
 			if (verbose) console.log(`Preserving file dependency for ${name}`)
 			fixedPackages[name] = details
 			continue
 		}
 
-		if (!url || typeof url !== 'string') {
-			if (verbose) console.warn(`No valid URL for package ${name}, keeping as is`)
-			fixedPackages[name] = details
-			continue
-		}
-
-		if (verbose) console.log(`Rewriting URL ${url} for dependency ${name}`)
-
-		// Create a new array with the URL rewritten
-		const newDetails = [...details]
-
-		// For git dependencies, remove integrity
-		if (url.startsWith('git+') || url.startsWith('https://codeload.github.com/')) {
-			if (verbose) console.log(`Removing integrity for git dependency ${name}`)
-			if (newDetails.length >= 4) {
-				newDetails[3] = undefined // Remove integrity
+		// ❗️Empty or missing URL — infer and replace it
+		if (!url || url === '') {
+			const inferredUrl = inferNpmUrl(nameVersion)
+			if (verbose) console.log(`Inferred URL for ${name}: ${inferredUrl}`)
+			newDetails[1] = urlToName(inferredUrl)
+		} else {
+			if (verbose) console.log(`Rewriting URL ${url} for dependency ${name}`)
+			newDetails[1] = urlToName(url)
+
+			if (url.startsWith('git+') || url.startsWith('https://codeload.github.com/')) {
+				if (verbose) console.log(`Removing integrity for git dependency ${name}`)
+				if (newDetails.length >= 4) {
+					newDetails[3] = undefined
+				}
 			}
 		}
 
-		// Rewrite the URL to the local path
-		newDetails[1] = urlToName(url)
-
 		fixedPackages[name] = newDetails
 	}
 
-	// Create a new lockfile with the fixed packages
 	const fixedLockData = {
 		...lockData,
 		packages: fixedPackages
 	}
 
-	if (verbose) console.log('Done')
+	if (verbose) console.log('Lockfile fixup complete')
 
 	return fixedLockData
 }
 
-const showUsage = async () => {
+const showUsage = () => {
 	process.stderr.write(`
 syntax: fixup-bun-lock [path to bun.lock] [options]
 
@@ -90,10 +91,10 @@ Options:
 const main = async () => {
 	const args = process.argv.slice(2)
 	let next, lockFile, verbose
-	while (next = args.shift()) {
-		if (next == '--verbose' || next == '-v') {
+	while ((next = args.shift())) {
+		if (next === '--verbose' || next === '-v') {
 			verbose = true
-		} else if (next == '--help' || next == '-h') {
+		} else if (next === '--help' || next === '-h') {
 			showUsage()
 		} else if (!lockFile) {
 			lockFile = next
@@ -109,16 +110,11 @@ const main = async () => {
 	}
 
 	const fixedData = await fixupBunLock(lockContents, verbose)
-
-	// Format the JSON in the same style as the original bun.lock file
-	// This preserves formatting that Bun expects
 	const jsonOutput = JSON.stringify(fixedData, null, 2)
-
 	await fs.promises.writeFile(lockFile || 'bun.lock', jsonOutput)
 }
 
-main()
-	.catch(e => {
-		console.error(e)
-		process.exit(1)
-	})
+main().catch((e) => {
+	console.error(e)
+	process.exit(1)
+})
diff --git a/pkgs/build-support/node/fetch-bun-deps/tests/bun-init.lock b/pkgs/build-support/node/fetch-bun-deps/tests/bun-init.lock
new file mode 100644
index 000000000000..e04b848dcf97
--- /dev/null
+++ b/pkgs/build-support/node/fetch-bun-deps/tests/bun-init.lock
@@ -0,0 +1,25 @@
+{
+  "lockfileVersion": 1,
+  "workspaces": {
+    "": {
+      "name": "bun-test",
+      "devDependencies": {
+        "@types/bun": "latest",
+      },
+      "peerDependencies": {
+        "typescript": "^5",
+      },
+    },
+  },
+  "packages": {
+    "@types/bun": ["@types/bun@1.2.15", "", { "dependencies": { "bun-types": "1.2.15" } }, "sha512-U1ljPdBEphF0nw1MIk0hI7kPg7dFdPyM7EenHsp6W5loNHl7zqy6JQf/RKCgnUn2KDzUpkBwHPnEJEjII594bA=="],
+
+    "@types/node": ["@types/node@22.15.30", "", { "dependencies": { "undici-types": "~6.21.0" } }, "sha512-6Q7lr06bEHdlfplU6YRbgG1SFBdlsfNC4/lX+SkhiTs0cpJkOElmWls8PxDFv4yY/xKb8Y6SO0OmSX4wgqTZbA=="],
+
+    "bun-types": ["bun-types@1.2.15", "", { "dependencies": { "@types/node": "*" } }, "sha512-NarRIaS+iOaQU1JPfyKhZm4AsUOrwUOqRNHY0XxI8GI8jYxiLXLcdjYMG9UKS+fwWasc1uw1htV9AX24dD+p4w=="],
+
+    "typescript": ["typescript@5.8.3", "", { "bin": { "tsc": "bin/tsc", "tsserver": "bin/tsserver" } }, "sha512-p1diW6TqL9L07nNxvRMM7hMMw4c5XOo/1ibL4aAIGmSAt9slTE1Xgw5KWuof2uTOvCg9BY7ZRi+GaF+7sfgPeQ=="],
+
+    "undici-types": ["undici-types@6.21.0", "", {}, "sha512-iwDZqg0QAGrg9Rav5H4n0M64c3mkR59cJ6wQp+7C4nI0gsmExaedaYLNO44eT4AtBBwjbTiGPMlt2Md0T9H9JQ=="],
+  }
+}
\ No newline at end of file
diff --git a/pkgs/build-support/node/fetch-bun-deps/tests/default.nix b/pkgs/build-support/node/fetch-bun-deps/tests/default.nix
index bbd1f5913bbd..011b28c1d6ad 100644
--- a/pkgs/build-support/node/fetch-bun-deps/tests/default.nix
+++ b/pkgs/build-support/node/fetch-bun-deps/tests/default.nix
@@ -30,4 +30,9 @@
     bunLock = ./complex.lock;
     sha256 = "sha256-BbqqdXnrebOurDhcz4pnPtRuSH1QAA6emRoJEpy4DlY=";
   };
+
+  bunInitDep = testers.invalidateFetcherByDrvHash fetchBunDeps {
+    bunLock = ./bun-init.lock;
+    sha256 = "sha256-4b/LOiAt+pQ6rKf7zNOyCB0/TDXfdw91LAqi985ZzjQ=";
+  };
 }
