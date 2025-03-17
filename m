From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 2.2.8 -> 3.0.0-alpha.2
Date: Mon, 17 Mar 2025 16:06:40 +0000
Message-ID: <390705.patch.23822a21e7ee@nixpkgs.nixlore.dev>
In-Reply-To: <390705@nixpkgs.nixlore.dev>
References: <390705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390705/commits/23822a21e7ee550a906fc28dd8da7f7a755d254f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vue-language-server/package-lock.json  | 110 ++++++++++--------
 .../vu/vue-language-server/package.nix        |   6 +-
 2 files changed, 63 insertions(+), 53 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package-lock.json b/pkgs/by-name/vu/vue-language-server/package-lock.json
index 85bc64d9448c..b1e350888435 100644
--- a/pkgs/by-name/vu/vue-language-server/package-lock.json
+++ b/pkgs/by-name/vu/vue-language-server/package-lock.json
@@ -1,25 +1,28 @@
 {
 	"name": "@vue/language-server",
-	"version": "2.2.8",
+	"version": "3.0.0-alpha.2",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@vue/language-server",
-			"version": "2.2.8",
+			"version": "3.0.0-alpha.2",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
 				"@volar/language-server": "~2.4.11",
 				"@volar/test-utils": "~2.4.11",
-				"@vue/language-core": "2.2.8",
-				"@vue/language-service": "2.2.8",
-				"@vue/typescript-plugin": "2.2.8",
+				"@vue/language-core": "3.0.0-alpha.2",
+				"@vue/language-service": "3.0.0-alpha.2",
+				"@vue/typescript-plugin": "3.0.0-alpha.2",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			},
 			"bin": {
 				"vue-language-server": "bin/vue-language-server.js"
+			},
+			"devDependencies": {
+				"@typescript/server-harness": "latest"
 			}
 		},
 		"node_modules/@babel/helper-string-parser": {
@@ -41,12 +44,12 @@
 			}
 		},
 		"node_modules/@babel/parser": {
-			"version": "7.26.9",
-			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.9.tgz",
-			"integrity": "sha512-81NWa1njQblgZbQHxWHpxxCzNsa3ZwvFqpUg7P+NNUU6f3UU2jBEg4OlF/J6rl8+PQGh1q6/zWScd001YwcA5A==",
+			"version": "7.26.10",
+			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.10.tgz",
+			"integrity": "sha512-6aQR2zGE/QFi8JpDLjUZEPYOs7+mhKXm86VaKFiLP35JQwQb6bwUE+XbvkH0EptsYhbNBSUGaUBLKqxH1xSgsA==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/types": "^7.26.9"
+				"@babel/types": "^7.26.10"
 			},
 			"bin": {
 				"parser": "bin/babel-parser.js"
@@ -56,9 +59,9 @@
 			}
 		},
 		"node_modules/@babel/types": {
-			"version": "7.26.9",
-			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.9.tgz",
-			"integrity": "sha512-Y3IR1cRnOxOCDvMmNiym7XpXQ93iGDDPHx+Zj+NM+rg0fBaShfQLkg+hKPaZCEvg5N/LeCo4+Rj/i3FuJsIQaw==",
+			"version": "7.26.10",
+			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.10.tgz",
+			"integrity": "sha512-emqcG3vHrpxUKTrxcblR36dcrcoRDvKmnL/dCL6ZsHaShW80qxCAcNhzQZrpeM765VzEos+xOi4s+r4IXzTwdQ==",
 			"license": "MIT",
 			"dependencies": {
 				"@babel/helper-string-parser": "^7.25.9",
@@ -129,24 +132,31 @@
 			"integrity": "sha512-qqNS/YD0Nck5wtQLCPHAfGVgWbbGafxSPjNh0ekYPFSNNqnDH2kamnduzYly8IiADmeVx/MfAE1njMEjVeHTMA==",
 			"license": "MIT"
 		},
+		"node_modules/@typescript/server-harness": {
+			"version": "0.3.5",
+			"resolved": "https://registry.npmjs.org/@typescript/server-harness/-/server-harness-0.3.5.tgz",
+			"integrity": "sha512-YT9oe27zm7HdGXYad5SZrdJzVe9eavG3F6YplsWvAraowGtuDeY7FHPVuQPtQj6GxG097Us4JDkA8n5I4iQovQ==",
+			"dev": true,
+			"license": "MIT"
+		},
 		"node_modules/@volar/language-core": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.11.tgz",
-			"integrity": "sha512-lN2C1+ByfW9/JRPpqScuZt/4OrUUse57GLI6TbLgTIqBVemdl1wNcZ1qYGEo2+Gw8coYLgCy7SuKqn6IrQcQgg==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.12.tgz",
+			"integrity": "sha512-RLrFdXEaQBWfSnYGVxvR2WrO6Bub0unkdHYIdC31HzIEqATIuuhRRzYu76iGPZ6OtA4Au1SnW0ZwIqPP217YhA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/source-map": "2.4.11"
+				"@volar/source-map": "2.4.12"
 			}
 		},
 		"node_modules/@volar/language-server": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.11.tgz",
-			"integrity": "sha512-W9P8glH1M8LGREJ7yHRCANI5vOvTrRO15EMLdmh5WNF9sZYSEbQxiHKckZhvGIkbeR1WAlTl3ORTrJXUghjk7g==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.12.tgz",
+			"integrity": "sha512-KC0YqTXCZMaImMWyAKC+dLB2BXjfz80kqesJkV6oXxJsGEQPfmdqug299idwtrT6FVSmZ7q5UrPfvgKwA0S3JA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
-				"@volar/language-service": "2.4.11",
-				"@volar/typescript": "2.4.11",
+				"@volar/language-core": "2.4.12",
+				"@volar/language-service": "2.4.12",
+				"@volar/typescript": "2.4.12",
 				"path-browserify": "^1.0.1",
 				"request-light": "^0.7.0",
 				"vscode-languageserver": "^9.0.1",
@@ -156,42 +166,42 @@
 			}
 		},
 		"node_modules/@volar/language-service": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.11.tgz",
-			"integrity": "sha512-KIb6g8gjUkS2LzAJ9bJCLIjfsJjeRtmXlu7b2pDFGD3fNqdbC53cCAKzgWDs64xtQVKYBU13DLWbtSNFtGuMLQ==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.12.tgz",
+			"integrity": "sha512-nifOPGYYPnCmxja6/ML/Gl2EgFkUdw4gLbYqbh8FjqX3gSpXSZl/0ebqORjKo1KW56YWHWRZd1jFutEtCiRYhA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
+				"@volar/language-core": "2.4.12",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/source-map": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.11.tgz",
-			"integrity": "sha512-ZQpmafIGvaZMn/8iuvCFGrW3smeqkq/IIh9F1SdSx9aUl0J4Iurzd6/FhmjNO5g2ejF3rT45dKskgXWiofqlZQ==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.12.tgz",
+			"integrity": "sha512-bUFIKvn2U0AWojOaqf63ER0N/iHIBYZPpNGogfLPQ68F5Eet6FnLlyho7BS0y2HJ1jFhSif7AcuTx1TqsCzRzw==",
 			"license": "MIT"
 		},
 		"node_modules/@volar/test-utils": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.11.tgz",
-			"integrity": "sha512-ogkLldPqFa/j9302Ns+nWeyTCQv8d4c7iN4t8ziq7j0XeMKWYsTAjLsx/9z0MTNrecBAcocgzEvCricASSq+Hw==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.12.tgz",
+			"integrity": "sha512-8nIP0qGt1jANEuWY8Pm5658UsxbWl3p4N5XUNA/SZmuHvb9C3vygjLIWFHf0+Apbvy6yNwbKsRxawoYCoh+kkQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
-				"@volar/language-server": "2.4.11",
+				"@volar/language-core": "2.4.12",
+				"@volar/language-server": "2.4.12",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/typescript": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.11.tgz",
-			"integrity": "sha512-2DT+Tdh88Spp5PyPbqhyoYavYCPDsqbHLFwcUI9K1NlY1YgUJvujGdrqUp0zWxnW7KWNTr3xSpMuv2WnaTKDAw==",
+			"version": "2.4.12",
+			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.12.tgz",
+			"integrity": "sha512-HJB73OTJDgPc80K30wxi3if4fSsZZAOScbj2fcicMuOPoOkcf9NNAINb33o+DzhBdF9xTKC1gnPmIRDous5S0g==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
+				"@volar/language-core": "2.4.12",
 				"path-browserify": "^1.0.1",
 				"vscode-uri": "^3.0.8"
 			}
@@ -249,9 +259,9 @@
 			}
 		},
 		"node_modules/@vue/language-core": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.2.8.tgz",
-			"integrity": "sha512-rrzB0wPGBvcwaSNRriVWdNAbHQWSf0NlGqgKHK5mEkXpefjUlVRP62u03KvwZpvKVjRnBIQ/Lwre+Mx9N6juUQ==",
+			"version": "3.0.0-alpha.2",
+			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-3.0.0-alpha.2.tgz",
+			"integrity": "sha512-GFbo3BM7sxkSNSZVz6+Pq3f/sEyRspGb+7Sqoxnm/rCjPtFOklcIADakhXFN4VmKgwOO1mfjCzuvTkZORv3BMw==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
@@ -273,18 +283,18 @@
 			}
 		},
 		"node_modules/@vue/language-service": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.2.8.tgz",
-			"integrity": "sha512-MQYpg7ZcnndCTr92a4LV50w6O4rJh6kGHrGv2vBQsRtSDJDy9tq7jSdE2lzqXMYfEGUekufNr7lvmOBPkjFblw==",
+			"version": "3.0.0-alpha.2",
+			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-3.0.0-alpha.2.tgz",
+			"integrity": "sha512-fr+GOWRr3H2l6cJ5DP54BI7exzHC7L6m7UBSJt57QPzL9RDrRos+ucuOIU8B/8xE4cWLugYHGBHK0mcW66KMfA==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-core": "~2.4.11",
 				"@volar/language-service": "~2.4.11",
 				"@volar/typescript": "~2.4.11",
 				"@vue/compiler-dom": "^3.5.0",
-				"@vue/language-core": "2.2.8",
+				"@vue/language-core": "3.0.0-alpha.2",
 				"@vue/shared": "^3.5.0",
-				"@vue/typescript-plugin": "2.2.8",
+				"@vue/typescript-plugin": "3.0.0-alpha.2",
 				"alien-signals": "^1.0.3",
 				"path-browserify": "^1.0.1",
 				"volar-service-css": "0.0.62",
@@ -308,13 +318,13 @@
 			"license": "MIT"
 		},
 		"node_modules/@vue/typescript-plugin": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.2.8.tgz",
-			"integrity": "sha512-9fzhFYrzIsPm5Qylv6yBmV1tISqkUhE1PD5uBwkeLCxIwNUjIbnGBdN8HszDa1ZWFWuBsbQpx7FxmV7vQincDw==",
+			"version": "3.0.0-alpha.2",
+			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-3.0.0-alpha.2.tgz",
+			"integrity": "sha512-uzkw4VWk3cXN/XPRd7txh/gJQ5jjv2bQ5mz6fDH/Y5bo2Z6/28ZIZSTIfPyXlFh5y1/IY2G/UwrEJzsrcK25aQ==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/typescript": "~2.4.11",
-				"@vue/language-core": "2.2.8",
+				"@vue/language-core": "3.0.0-alpha.2",
 				"@vue/shared": "^3.5.0"
 			}
 		},
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index f8fe74571342..4fe3eb5f3598 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "vue-language-server";
-  version = "2.2.8";
+  version = "3.0.0-alpha.2";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@vue/language-server/-/language-server-${version}.tgz";
-    hash = "sha256-bgec/0/QmuDd7Nh+LdYnmb95ss6Hv685Nf7XNONOTcs=";
+    hash = "sha256-YXk4Io/JlqknsVDYZVWqvRQygrJ0iLBvYl1RwcYobS4=";
   };
 
-  npmDepsHash = "sha256-GqIIVS5I21uF2JIUTNs6tkbII6KQ/2xnDoXaTYxahME=";
+  npmDepsHash = "sha256-caMg7ROS/XKv6fZ7/OMl7DIRYWcaSZ8UeHFr2kw4+BE=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
