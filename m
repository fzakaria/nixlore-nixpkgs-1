From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] fetch-yarn-deps: fix "Incomplete URL substring sanitization"
Date: Tue, 17 Sep 2024 13:31:37 +0000
Message-ID: <342541.patch.a9c9441997fc@nixpkgs.nixlore.dev>
In-Reply-To: <342541@nixpkgs.nixlore.dev>
References: <342541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342541/commits/a9c9441997fcb49f7d6ee5e03a0bc79b3a9e0bc8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'https://codeload.github.com' may be followed by an arbitrary host name.
---
 pkgs/build-support/node/fetch-yarn-deps/fixup.js | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/fixup.js b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
index a359cd58a916..0b87393b1fff 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/fixup.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/fixup.js
@@ -23,7 +23,7 @@ const fixupYarnLock = async (lockContents, verbose) => {
 			}
 			const [ url, hash ] = pkg.resolved.split("#", 2)
 
-			if (hash || url.startsWith("https://codeload.github.com")) {
+			if (hash || url.startsWith("https://codeload.github.com/")) {
 				if (verbose) console.log(`Removing integrity for git dependency ${dep}`)
 				delete pkg.integrity
 			}
