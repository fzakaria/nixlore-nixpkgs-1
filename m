From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] fetch-yarn-deps: handle yarn.lock deps without a resolved url
Date: Fri, 07 Jun 2024 13:37:35 +0000
Message-ID: <318015.patch.2400268a3829@nixpkgs.nixlore.dev>
In-Reply-To: <318015@nixpkgs.nixlore.dev>
References: <318015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318015/commits/2400268a3829b28dc4fd2874b8d739c9c9a03667
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/fixup.js | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index 732e569aba7b..a359cd58a916 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -12,6 +12,15 @@ const fixupYarnLock = async (lockContents, verbose) => {
 	const fixedData = Object.fromEntries(
 		Object.entries(lockData.object)
 		.map(([dep, pkg]) => {
+			if (pkg.resolved === undefined) {
+				console.warn(`no resolved URL for package ${dep}`)
+				var maybeFile = dep.split("@", 2)[1]
+				if (maybeFile.startsWith("file:")) {
+					console.log(`Rewriting URL for local file dependency ${dep}`)
+					pkg.resolved = maybeFile
+				}
+				return [dep, pkg]
+			}
 			const [ url, hash ] = pkg.resolved.split("#", 2)
 
 			if (hash || url.startsWith("https://codeload.github.com")) {
