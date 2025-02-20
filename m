From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/18] openvscode-server: remove unneeded patch
Date: Thu, 20 Feb 2025 13:08:36 +0000
Message-ID: <383648.patch.16a5b6454808@nixpkgs.nixlore.dev>
In-Reply-To: <383648@nixpkgs.nixlore.dev>
References: <383648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383648/commits/16a5b6454808323f864d0a9daa0ef50458a43a0a
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../remove-node-download.patch                | 30 -------------------
 1 file changed, 30 deletions(-)
 delete mode 100644 pkgs/servers/openvscode-server/remove-node-download.patch

diff --git a/pkgs/servers/openvscode-server/remove-node-download.patch b/pkgs/servers/openvscode-server/remove-node-download.patch
deleted file mode 100644
index f8df53770acc..000000000000
--- a/pkgs/servers/openvscode-server/remove-node-download.patch
+++ /dev/null
@@ -1,30 +0,0 @@
-diff --git a/build/gulpfile.reh.js b/build/gulpfile.reh.js
-index 4630eaad3cc..96b165b0949 100644
---- a/build/gulpfile.reh.js
-+++ b/build/gulpfile.reh.js
-@@ -271,9 +271,6 @@ function packageTask(type, platform, arch, sourceFolderName, destinationFolderNa
- 			.pipe(util.stripSourceMappingURL())
- 			.pipe(jsFilter.restore);
-
--		const nodePath = `.build/node/v${nodeVersion}/${platform}-${arch}`;
--		const node = gulp.src(`${nodePath}/**`, { base: nodePath, dot: true });
--
- 		let web = [];
- 		if (type === 'reh-web') {
- 			web = [
-@@ -290,7 +287,6 @@ function packageTask(type, platform, arch, sourceFolderName, destinationFolderNa
- 			license,
- 			sources,
- 			deps,
--			node,
- 			...web
- 		);
-
-@@ -408,7 +404,6 @@ function tweakProductForServerWeb(product) {
- 			const destinationFolderName = `vscode-${type}${dashed(platform)}${dashed(arch)}`;
-
- 			const serverTaskCI = task.define(`vscode-${type}${dashed(platform)}${dashed(arch)}${dashed(minified)}-ci`, task.series(
--				gulp.task(`node-${platform}-${arch}`),
- 				util.rimraf(path.join(BUILD_ROOT, destinationFolderName)),
- 				packageTask(type, platform, arch, sourceFolderName, destinationFolderName)
- 			));
