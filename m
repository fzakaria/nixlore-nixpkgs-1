From: "f0x" <f0x@cthu.lu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetch-yarn-deps: retry on https failure
Date: Fri, 05 Jan 2024 20:15:19 +0000
Message-ID: <279000.patch.19b6a1717d8e@nixpkgs.nixlore.dev>
In-Reply-To: <279000@nixpkgs.nixlore.dev>
References: <279000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279000/commits/19b6a1717d8eba8399ff5d300fb401cdb91d6ef9
X-GitHub-Login: f0x52
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/node/fetch-yarn-deps/index.js | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/node/fetch-yarn-deps/index.js b/pkgs/build-support/node/fetch-yarn-deps/index.js
index e60fdeb54330..31fc7c2e6c16 100755
--- a/pkgs/build-support/node/fetch-yarn-deps/index.js
+++ b/pkgs/build-support/node/fetch-yarn-deps/index.js
@@ -42,7 +42,10 @@ const downloadFileHttps = (fileName, url, expectedHash, hashType = 'sha1') => {
 				} else if (h != expectedHash) return reject(new Error(`hash mismatch, expected ${expectedHash}, got ${h}`))
 				resolve()
 			})
-                        res.on('error', e => reject(e))
+		}).on("error", (e) => {
+			// error handler needs to be installed here, using res.on() in callback is registered too late for some errors
+			console.error(`Error fetching ${url}:`, e.code, ", retrying")
+			return get(url, redirects + 1)
 		})
 		get(url)
 	})
