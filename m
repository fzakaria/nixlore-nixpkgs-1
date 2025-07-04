From: "Brian McGillion" <bmg.avoin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 2.2.8 -> 3.0.1
Date: Fri, 04 Jul 2025 04:24:51 +0000
Message-ID: <422276.patch.b8d8a6a0a15a@nixpkgs.nixlore.dev>
In-Reply-To: <422276@nixpkgs.nixlore.dev>
References: <422276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422276/commits/b8d8a6a0a15aeafa4422ccf75dc599fa44788387
X-GitHub-Login: brianmcgillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: https://github.com/NixOS/nixpkgs/issues/421592

The language server now pulls in a git dependency which required adding
forceGitDeps.

https://github.com/vuejs/language-tools/blob/32f91d4fe712a042bed7d6f9aa1e41badf8db0c4/pnpm-lock.yaml#L469-L471

Signed-off-by: Brian McGillion <bmg.avoin@gmail.com>
---
 .../vu/vue-language-server/package-lock.json  | 357 ++++++++++--------
 .../vu/vue-language-server/package.nix        |   8 +-
 2 files changed, 196 insertions(+), 169 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package-lock.json b/pkgs/by-name/vu/vue-language-server/package-lock.json
index 85bc64d9448c..af10033e117a 100644
--- a/pkgs/by-name/vu/vue-language-server/package-lock.json
+++ b/pkgs/by-name/vu/vue-language-server/package-lock.json
@@ -1,52 +1,56 @@
 {
 	"name": "@vue/language-server",
-	"version": "2.2.8",
+	"version": "3.0.1",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@vue/language-server",
-			"version": "2.2.8",
+			"version": "3.0.1",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.11",
-				"@volar/language-server": "~2.4.11",
-				"@volar/test-utils": "~2.4.11",
-				"@vue/language-core": "2.2.8",
-				"@vue/language-service": "2.2.8",
-				"@vue/typescript-plugin": "2.2.8",
-				"vscode-languageserver-protocol": "^3.17.5",
+				"@volar/language-server": "2.4.17",
+				"@vue/language-core": "3.0.1",
+				"@vue/language-service": "3.0.1",
+				"@vue/typescript-plugin": "3.0.1",
 				"vscode-uri": "^3.0.8"
 			},
 			"bin": {
 				"vue-language-server": "bin/vue-language-server.js"
+			},
+			"devDependencies": {
+				"@typescript/server-harness": "latest",
+				"@volar/test-utils": "2.4.17"
+			},
+			"peerDependencies": {
+				"typescript": "*"
 			}
 		},
 		"node_modules/@babel/helper-string-parser": {
-			"version": "7.25.9",
-			"resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.25.9.tgz",
-			"integrity": "sha512-4A/SCr/2KLd5jrtOMFzaKjVtAei3+2r/NChoBNoZ3EyP/+GlhoaEGoWOZUmFmoITP7zOJyHIMm+DYRd8o3PvHA==",
+			"version": "7.27.1",
+			"resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.27.1.tgz",
+			"integrity": "sha512-qMlSxKbpRlAridDExk92nSobyDdpPijUq2DW6oDnUqd0iOGxmQjyqhMIihI9+zv4LPyZdRje2cavWPbCbWm3eA==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=6.9.0"
 			}
 		},
 		"node_modules/@babel/helper-validator-identifier": {
-			"version": "7.25.9",
-			"resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.25.9.tgz",
-			"integrity": "sha512-Ed61U6XJc3CVRfkERJWDz4dJwKe7iLmmJsbOGu9wSloNSFttHV0I8g6UAgb7qnK5ly5bGLPd4oXZlxCdANBOWQ==",
+			"version": "7.27.1",
+			"resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.27.1.tgz",
+			"integrity": "sha512-D2hP9eA+Sqx1kBZgzxZh0y1trbuU+JoDkiEwqhQ36nodYqJwyEIhPSdMNd7lOm/4io72luTPWH20Yda0xOuUow==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=6.9.0"
 			}
 		},
 		"node_modules/@babel/parser": {
-			"version": "7.26.9",
-			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.9.tgz",
-			"integrity": "sha512-81NWa1njQblgZbQHxWHpxxCzNsa3ZwvFqpUg7P+NNUU6f3UU2jBEg4OlF/J6rl8+PQGh1q6/zWScd001YwcA5A==",
+			"version": "7.28.0",
+			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.28.0.tgz",
+			"integrity": "sha512-jVZGvOxOuNSsuQuLRTh13nU0AogFlw32w/MT+LV6D3sP5WdbW61E77RnkbaO2dUvmPAYrBDJXGn5gGS6tH4j8g==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/types": "^7.26.9"
+				"@babel/types": "^7.28.0"
 			},
 			"bin": {
 				"parser": "bin/babel-parser.js"
@@ -56,13 +60,13 @@
 			}
 		},
 		"node_modules/@babel/types": {
-			"version": "7.26.9",
-			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.9.tgz",
-			"integrity": "sha512-Y3IR1cRnOxOCDvMmNiym7XpXQ93iGDDPHx+Zj+NM+rg0fBaShfQLkg+hKPaZCEvg5N/LeCo4+Rj/i3FuJsIQaw==",
+			"version": "7.28.0",
+			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.28.0.tgz",
+			"integrity": "sha512-jYnje+JyZG5YThjHiF28oT4SIZLnYOcSBb6+SDaFIyzDVSkXQmQQYclJ2R+YxcdmK0AX6x1E5OQNtuh3jHDrUg==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/helper-string-parser": "^7.25.9",
-				"@babel/helper-validator-identifier": "^7.25.9"
+				"@babel/helper-string-parser": "^7.27.1",
+				"@babel/helper-validator-identifier": "^7.27.1"
 			},
 			"engines": {
 				"node": ">=6.9.0"
@@ -88,8 +92,7 @@
 		},
 		"node_modules/@emmetio/css-parser": {
 			"version": "0.4.0",
-			"resolved": "https://registry.npmjs.org/@emmetio/css-parser/-/css-parser-0.4.0.tgz",
-			"integrity": "sha512-z7wkxRSZgrQHXVzObGkXG+Vmj3uRlpM11oCZ9pbaz0nFejvCDmAiNDpY75+wgXOcffKpj4rzGtwGaZxfJKsJxw==",
+			"resolved": "git+ssh://git@github.com/ramya-rao-a/css-parser.git#370c480ac103bd17c7bcfb34bf5d577dc40d3660",
 			"license": "MIT",
 			"dependencies": {
 				"@emmetio/stream-reader": "^2.2.0",
@@ -123,30 +126,58 @@
 			"integrity": "sha512-ZsZ2I9Vzso3Ho/pjZFsmmZ++FWeEd/txqybHTm4OgaZzdS8V9V/YYWQwg5TC38Z7uLWUV1vavpLLbjJtKubR1A==",
 			"license": "MIT"
 		},
+		"node_modules/@isaacs/balanced-match": {
+			"version": "4.0.1",
+			"resolved": "https://registry.npmjs.org/@isaacs/balanced-match/-/balanced-match-4.0.1.tgz",
+			"integrity": "sha512-yzMTt9lEb8Gv7zRioUilSglI0c0smZ9k5D65677DLWLtWJaXIS3CqcGyUFByYKlnUj6TkjLVs54fBl6+TiGQDQ==",
+			"license": "MIT",
+			"engines": {
+				"node": "20 || >=22"
+			}
+		},
+		"node_modules/@isaacs/brace-expansion": {
+			"version": "5.0.0",
+			"resolved": "https://registry.npmjs.org/@isaacs/brace-expansion/-/brace-expansion-5.0.0.tgz",
+			"integrity": "sha512-ZT55BDLV0yv0RBm2czMiZ+SqCGO7AvmOM3G/w2xhVPH+te0aKgFjmBvGlL1dH+ql2tgGO3MVrbb3jCKyvpgnxA==",
+			"license": "MIT",
+			"dependencies": {
+				"@isaacs/balanced-match": "^4.0.1"
+			},
+			"engines": {
+				"node": "20 || >=22"
+			}
+		},
 		"node_modules/@johnsoncodehk/pug-beautify": {
 			"version": "0.2.2",
 			"resolved": "https://registry.npmjs.org/@johnsoncodehk/pug-beautify/-/pug-beautify-0.2.2.tgz",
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
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.17.tgz",
+			"integrity": "sha512-chmRZMbKmcGpKMoO7Reb70uiLrzo0KWC2CkFttKUuKvrE+VYgi+fL9vWMJ07Fv5ulX0V1TAyyacN9q3nc5/ecA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/source-map": "2.4.11"
+				"@volar/source-map": "2.4.17"
 			}
 		},
 		"node_modules/@volar/language-server": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.11.tgz",
-			"integrity": "sha512-W9P8glH1M8LGREJ7yHRCANI5vOvTrRO15EMLdmh5WNF9sZYSEbQxiHKckZhvGIkbeR1WAlTl3ORTrJXUghjk7g==",
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.17.tgz",
+			"integrity": "sha512-KUa0v5JjgbQ8hqDTJDoUFDcAfHoE34kd13qAldHst2+zCeOoAthDBg6ZU7d2cGQznCsx7Vm0k5dRrOxj8JG+dg==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
-				"@volar/language-service": "2.4.11",
-				"@volar/typescript": "2.4.11",
+				"@volar/language-core": "2.4.17",
+				"@volar/language-service": "2.4.17",
+				"@volar/typescript": "2.4.17",
 				"path-browserify": "^1.0.1",
 				"request-light": "^0.7.0",
 				"vscode-languageserver": "^9.0.1",
@@ -156,42 +187,43 @@
 			}
 		},
 		"node_modules/@volar/language-service": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.11.tgz",
-			"integrity": "sha512-KIb6g8gjUkS2LzAJ9bJCLIjfsJjeRtmXlu7b2pDFGD3fNqdbC53cCAKzgWDs64xtQVKYBU13DLWbtSNFtGuMLQ==",
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.17.tgz",
+			"integrity": "sha512-FPmLSJL5znBbfDANuemGeXY3WSLqACs8+NcC4BtATD77nQBx5zubsSXlU1lVJv005pzXqtyhd4dzICUTwo61CQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
+				"@volar/language-core": "2.4.17",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/source-map": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.11.tgz",
-			"integrity": "sha512-ZQpmafIGvaZMn/8iuvCFGrW3smeqkq/IIh9F1SdSx9aUl0J4Iurzd6/FhmjNO5g2ejF3rT45dKskgXWiofqlZQ==",
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.17.tgz",
+			"integrity": "sha512-QDybtQyO3Ms/NjFqNHTC5tbDN2oK5VH7ZaKrcubtfHBDj63n2pizHC3wlMQ+iT55kQXZUUAbmBX5L1C8CHFeBw==",
 			"license": "MIT"
 		},
 		"node_modules/@volar/test-utils": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.11.tgz",
-			"integrity": "sha512-ogkLldPqFa/j9302Ns+nWeyTCQv8d4c7iN4t8ziq7j0XeMKWYsTAjLsx/9z0MTNrecBAcocgzEvCricASSq+Hw==",
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.17.tgz",
+			"integrity": "sha512-tyy7yodPZ2+nfjVy/oliO4/jxbTg1znYg+VoEAVxxOQ5908DAkC4uXqmmDQO/tP1neU+pb8Dy9YndEOrOUVXIA==",
+			"dev": true,
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
-				"@volar/language-server": "2.4.11",
+				"@volar/language-core": "2.4.17",
+				"@volar/language-server": "2.4.17",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/typescript": {
-			"version": "2.4.11",
-			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.11.tgz",
-			"integrity": "sha512-2DT+Tdh88Spp5PyPbqhyoYavYCPDsqbHLFwcUI9K1NlY1YgUJvujGdrqUp0zWxnW7KWNTr3xSpMuv2WnaTKDAw==",
+			"version": "2.4.17",
+			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.17.tgz",
+			"integrity": "sha512-3paEFNh4P5DkgNUB2YkTRrfUekN4brAXxd3Ow1syMqdIPtCZHbUy4AW99S5RO/7mzyTWPMdDSo3mqTpB/LPObQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.11",
+				"@volar/language-core": "2.4.17",
 				"path-browserify": "^1.0.1",
 				"vscode-uri": "^3.0.8"
 			}
@@ -216,26 +248,26 @@
 			"license": "MIT"
 		},
 		"node_modules/@vue/compiler-core": {
-			"version": "3.5.13",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.5.13.tgz",
-			"integrity": "sha512-oOdAkwqUfW1WqpwSYJce06wvt6HljgY3fGeM9NcVA1HaYOij3mZG9Rkysn0OHuyUAGMbEbARIpsG+LPVlBJ5/Q==",
+			"version": "3.5.17",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.5.17.tgz",
+			"integrity": "sha512-Xe+AittLbAyV0pabcN7cP7/BenRBNcteM4aSDCtRvGw0d9OL+HG1u/XHLY/kt1q4fyMeZYXyIYrsHuPSiDPosA==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/parser": "^7.25.3",
-				"@vue/shared": "3.5.13",
+				"@babel/parser": "^7.27.5",
+				"@vue/shared": "3.5.17",
 				"entities": "^4.5.0",
 				"estree-walker": "^2.0.2",
-				"source-map-js": "^1.2.0"
+				"source-map-js": "^1.2.1"
 			}
 		},
 		"node_modules/@vue/compiler-dom": {
-			"version": "3.5.13",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.5.13.tgz",
-			"integrity": "sha512-ZOJ46sMOKUjO3e94wPdCzQ6P1Lx/vhp2RSvfaab88Ajexs0AHeV0uasYhi99WPaogmBlRHNRuly8xV75cNTMDA==",
+			"version": "3.5.17",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.5.17.tgz",
+			"integrity": "sha512-+2UgfLKoaNLhgfhV5Ihnk6wB4ljyW1/7wUIog2puUqajiC29Lp5R/IKDdkebh9jTbTogTbsgB+OY9cEWzG95JQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@vue/compiler-core": "3.5.13",
-				"@vue/shared": "3.5.13"
+				"@vue/compiler-core": "3.5.17",
+				"@vue/shared": "3.5.17"
 			}
 		},
 		"node_modules/@vue/compiler-vue2": {
@@ -249,17 +281,17 @@
 			}
 		},
 		"node_modules/@vue/language-core": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.2.8.tgz",
-			"integrity": "sha512-rrzB0wPGBvcwaSNRriVWdNAbHQWSf0NlGqgKHK5mEkXpefjUlVRP62u03KvwZpvKVjRnBIQ/Lwre+Mx9N6juUQ==",
+			"version": "3.0.1",
+			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-3.0.1.tgz",
+			"integrity": "sha512-sq+/Mc1IqIexWEQ+Q2XPiDb5SxSvY5JPqHnMOl/PlF5BekslzduX8dglSkpC17VeiAQB6dpS+4aiwNLJRduCNw==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.11",
+				"@volar/language-core": "2.4.17",
 				"@vue/compiler-dom": "^3.5.0",
 				"@vue/compiler-vue2": "^2.7.16",
 				"@vue/shared": "^3.5.0",
-				"alien-signals": "^1.0.3",
-				"minimatch": "^9.0.3",
+				"alien-signals": "^2.0.5",
+				"minimatch": "^10.0.1",
 				"muggle-string": "^0.4.1",
 				"path-browserify": "^1.0.1"
 			},
@@ -273,49 +305,43 @@
 			}
 		},
 		"node_modules/@vue/language-service": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.2.8.tgz",
-			"integrity": "sha512-MQYpg7ZcnndCTr92a4LV50w6O4rJh6kGHrGv2vBQsRtSDJDy9tq7jSdE2lzqXMYfEGUekufNr7lvmOBPkjFblw==",
+			"version": "3.0.1",
+			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-3.0.1.tgz",
+			"integrity": "sha512-1BnOMOFN6SChox7+kY13tW3eeGQGzB3VVHP50xLUqIHFSEss+DYmkmu9tkeR1Oeg0AsYnKUCckAwlEEPl57e3w==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.11",
-				"@volar/language-service": "~2.4.11",
-				"@volar/typescript": "~2.4.11",
-				"@vue/compiler-dom": "^3.5.0",
-				"@vue/language-core": "2.2.8",
+				"@volar/language-service": "2.4.17",
+				"@vue/language-core": "3.0.1",
 				"@vue/shared": "^3.5.0",
-				"@vue/typescript-plugin": "2.2.8",
-				"alien-signals": "^1.0.3",
 				"path-browserify": "^1.0.1",
-				"volar-service-css": "0.0.62",
-				"volar-service-emmet": "0.0.62",
-				"volar-service-html": "0.0.62",
-				"volar-service-json": "0.0.62",
-				"volar-service-pug": "0.0.62",
-				"volar-service-pug-beautify": "0.0.62",
-				"volar-service-typescript": "0.0.62",
-				"volar-service-typescript-twoslash-queries": "0.0.62",
-				"vscode-css-languageservice": "^6.3.1",
+				"volar-service-css": "0.0.64",
+				"volar-service-emmet": "0.0.64",
+				"volar-service-html": "0.0.64",
+				"volar-service-json": "0.0.64",
+				"volar-service-pug": "0.0.64",
+				"volar-service-pug-beautify": "0.0.64",
+				"volar-service-typescript": "0.0.64",
+				"volar-service-typescript-twoslash-queries": "0.0.64",
 				"vscode-html-languageservice": "^5.2.0",
-				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@vue/shared": {
-			"version": "3.5.13",
-			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.5.13.tgz",
-			"integrity": "sha512-/hnE/qP5ZoGpol0a5mDi45bOd7t3tjYJBjsgCsivow7D48cJeV5l05RD82lPqi7gRiphZM37rnhW1l6ZoCNNnQ==",
+			"version": "3.5.17",
+			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.5.17.tgz",
+			"integrity": "sha512-CabR+UN630VnsJO/jHWYBC1YVXyMq94KKp6iF5MQgZJs5I8cmjw6oVMO1oDbtBkENSHSSn/UadWlW/OAgdmKrg==",
 			"license": "MIT"
 		},
 		"node_modules/@vue/typescript-plugin": {
-			"version": "2.2.8",
-			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.2.8.tgz",
-			"integrity": "sha512-9fzhFYrzIsPm5Qylv6yBmV1tISqkUhE1PD5uBwkeLCxIwNUjIbnGBdN8HszDa1ZWFWuBsbQpx7FxmV7vQincDw==",
+			"version": "3.0.1",
+			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-3.0.1.tgz",
+			"integrity": "sha512-uumf1v6TxseOl3n5Zp+aFCFoBEEpu96r2acPO4chFJAKia8be8kTgomP4tWZDOMn/YwFF7L9rk3bNle8cFqSEw==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/typescript": "~2.4.11",
-				"@vue/language-core": "2.2.8",
-				"@vue/shared": "^3.5.0"
+				"@volar/typescript": "2.4.17",
+				"@vue/language-core": "3.0.1",
+				"@vue/shared": "^3.5.0",
+				"path-browserify": "^1.0.1"
 			}
 		},
 		"node_modules/acorn": {
@@ -331,26 +357,11 @@
 			}
 		},
 		"node_modules/alien-signals": {
-			"version": "1.0.4",
-			"resolved": "https://registry.npmjs.org/alien-signals/-/alien-signals-1.0.4.tgz",
-			"integrity": "sha512-DJqqQD3XcsaQcQ1s+iE2jDUZmmQpXwHiR6fCAim/w87luaW+vmLY8fMlrdkmRwzaFXhkxf3rqPCR59tKVv1MDw==",
+			"version": "2.0.5",
+			"resolved": "https://registry.npmjs.org/alien-signals/-/alien-signals-2.0.5.tgz",
+			"integrity": "sha512-PdJB6+06nUNAClInE3Dweq7/2xVAYM64vvvS1IHVHSJmgeOtEdrAGyp7Z2oJtYm0B342/Exd2NT0uMJaThcjLQ==",
 			"license": "MIT"
 		},
-		"node_modules/balanced-match": {
-			"version": "1.0.2",
-			"resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
-			"integrity": "sha512-3oSeUO0TMV67hN1AmbXsK4yaqU7tjiHlbxRDZOpH0KW9+CeX4bRAaX0Anxt0tx2MrpRpWwQaPwIlISEJhYU5Pw==",
-			"license": "MIT"
-		},
-		"node_modules/brace-expansion": {
-			"version": "2.0.1",
-			"resolved": "https://registry.npmjs.org/brace-expansion/-/brace-expansion-2.0.1.tgz",
-			"integrity": "sha512-XnAIvQ8eM+kC6aULx6wuQiwVsnzsi9d3WxzV3FpWTGA19F621kwdbsAcFKXgKUHZWsy+mY6iL1sHTxWEFCytDA==",
-			"license": "MIT",
-			"dependencies": {
-				"balanced-match": "^1.0.0"
-			}
-		},
 		"node_modules/call-bind-apply-helpers": {
 			"version": "1.0.2",
 			"resolved": "https://registry.npmjs.org/call-bind-apply-helpers/-/call-bind-apply-helpers-1.0.2.tgz",
@@ -623,15 +634,15 @@
 			}
 		},
 		"node_modules/minimatch": {
-			"version": "9.0.5",
-			"resolved": "https://registry.npmjs.org/minimatch/-/minimatch-9.0.5.tgz",
-			"integrity": "sha512-G6T0ZX48xgozx7587koeX9Ys2NYy6Gmv//P89sEte9V9whIapMNF4idKxnW2QtCcLiTWlb/wfCabAtAFWhhBow==",
+			"version": "10.0.3",
+			"resolved": "https://registry.npmjs.org/minimatch/-/minimatch-10.0.3.tgz",
+			"integrity": "sha512-IPZ167aShDZZUMdRk66cyQAW3qr0WzbHkPdMYa8bzZhlHhO3jALbKdxcaak7W9FfT2rZNpQuUu4Od7ILEpXSaw==",
 			"license": "ISC",
 			"dependencies": {
-				"brace-expansion": "^2.0.1"
+				"@isaacs/brace-expansion": "^5.0.0"
 			},
 			"engines": {
-				"node": ">=16 || 14 >=14.17"
+				"node": "20 || >=22"
 			},
 			"funding": {
 				"url": "https://github.com/sponsors/isaacs"
@@ -692,9 +703,9 @@
 			"license": "MIT"
 		},
 		"node_modules/semver": {
-			"version": "7.7.1",
-			"resolved": "https://registry.npmjs.org/semver/-/semver-7.7.1.tgz",
-			"integrity": "sha512-hlq8tAfn0m/61p4BVRcPzIGr6LKiMwo4VM6dGi6pt4qcRkmNzTcWq6eCEjEh+qXjkMDvPlOFFSGwQjoEa6gyMA==",
+			"version": "7.7.2",
+			"resolved": "https://registry.npmjs.org/semver/-/semver-7.7.2.tgz",
+			"integrity": "sha512-RF0Fw+rO5AMf9MAyaRXI4AV0Ulj5lMHqVxxdSgiVbixSCXoEmmX/jk0CuJw4+3SqroYO9VoUh+HcuJivvtJemA==",
 			"license": "ISC",
 			"bin": {
 				"semver": "bin/semver.js"
@@ -718,19 +729,33 @@
 			"integrity": "sha512-VSsyNPPW74RpHwR8Fc21uubwHY7wMDeJLys2IX5zJNih+OnAnaifKHo+1LHT7DAdloQ7apeaaWg8l7qnf/TnEg==",
 			"license": "MIT"
 		},
+		"node_modules/typescript": {
+			"version": "5.8.3",
+			"resolved": "https://registry.npmjs.org/typescript/-/typescript-5.8.3.tgz",
+			"integrity": "sha512-p1diW6TqL9L07nNxvRMM7hMMw4c5XOo/1ibL4aAIGmSAt9slTE1Xgw5KWuof2uTOvCg9BY7ZRi+GaF+7sfgPeQ==",
+			"license": "Apache-2.0",
+			"peer": true,
+			"bin": {
+				"tsc": "bin/tsc",
+				"tsserver": "bin/tsserver"
+			},
+			"engines": {
+				"node": ">=14.17"
+			}
+		},
 		"node_modules/typescript-auto-import-cache": {
-			"version": "0.3.5",
-			"resolved": "https://registry.npmjs.org/typescript-auto-import-cache/-/typescript-auto-import-cache-0.3.5.tgz",
-			"integrity": "sha512-fAIveQKsoYj55CozUiBoj4b/7WpN0i4o74wiGY5JVUEoD0XiqDk1tJqTEjgzL2/AizKQrXxyRosSebyDzBZKjw==",
+			"version": "0.3.6",
+			"resolved": "https://registry.npmjs.org/typescript-auto-import-cache/-/typescript-auto-import-cache-0.3.6.tgz",
+			"integrity": "sha512-RpuHXrknHdVdK7wv/8ug3Fr0WNsNi5l5aB8MYYuXhq2UH5lnEB1htJ1smhtD5VeCsGr2p8mUDtd83LCQDFVgjQ==",
 			"license": "MIT",
 			"dependencies": {
 				"semver": "^7.3.8"
 			}
 		},
 		"node_modules/volar-service-css": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-css/-/volar-service-css-0.0.62.tgz",
-			"integrity": "sha512-JwNyKsH3F8PuzZYuqPf+2e+4CTU8YoyUHEHVnoXNlrLe7wy9U3biomZ56llN69Ris7TTy/+DEX41yVxQpM4qvg==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-css/-/volar-service-css-0.0.64.tgz",
+			"integrity": "sha512-BtLq85adIft+Q0PZqllKXMVH7HHk6UmM7Opuj43IhR4AOVkqbNIcsiXhuh12ITVJGTkCGa9xXAPzClorPya6EQ==",
 			"license": "MIT",
 			"dependencies": {
 				"vscode-css-languageservice": "^6.3.0",
@@ -747,12 +772,12 @@
 			}
 		},
 		"node_modules/volar-service-emmet": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-emmet/-/volar-service-emmet-0.0.62.tgz",
-			"integrity": "sha512-U4dxWDBWz7Pi4plpbXf4J4Z/ss6kBO3TYrACxWNsE29abu75QzVS0paxDDhI6bhqpbDFXlpsDhZ9aXVFpnfGRQ==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-emmet/-/volar-service-emmet-0.0.64.tgz",
+			"integrity": "sha512-cIGKpyOXKB9Dsqz3MJD1DF1GYEPfLE4VBoEtqewfx88qpf0dr/WbDnRhuljZ+VFlavkre4MvELzkCt8m9F6GqA==",
 			"license": "MIT",
 			"dependencies": {
-				"@emmetio/css-parser": "^0.4.0",
+				"@emmetio/css-parser": "ramya-rao-a/css-parser#vscode",
 				"@emmetio/html-matcher": "^1.3.0",
 				"@vscode/emmet-helper": "^2.9.3",
 				"vscode-uri": "^3.0.8"
@@ -767,9 +792,9 @@
 			}
 		},
 		"node_modules/volar-service-html": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-html/-/volar-service-html-0.0.62.tgz",
-			"integrity": "sha512-Zw01aJsZRh4GTGUjveyfEzEqpULQUdQH79KNEiKVYHZyuGtdBRYCHlrus1sueSNMxwwkuF5WnOHfvBzafs8yyQ==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-html/-/volar-service-html-0.0.64.tgz",
+			"integrity": "sha512-5xknMYKmZBFzp2399RlsnGce25PfNu9ViXa1s63Q8NP6xeXcF3lInFsV+1o2DWBoXZdnXcuRvWOA+K+JIZLEcA==",
 			"license": "MIT",
 			"dependencies": {
 				"vscode-html-languageservice": "^5.3.0",
@@ -786,9 +811,9 @@
 			}
 		},
 		"node_modules/volar-service-json": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-json/-/volar-service-json-0.0.62.tgz",
-			"integrity": "sha512-Ot+jP+/LzKcaGF7nzrn+gwpzAleb4ej5buO05M8KxfwfODte7o1blARKRoJ3Nv7ls0DBM38Dd5vjzvA9c/9Jtg==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-json/-/volar-service-json-0.0.64.tgz",
+			"integrity": "sha512-kZsqmeDR0w/iVkkoxfp4/DcblYmyFXBImVLzgIgyd685XZrb21wVmKcRsD/V+6l0N7/pGwN6m2scxt/mJmFkGQ==",
 			"license": "MIT",
 			"dependencies": {
 				"vscode-json-languageservice": "^5.4.0",
@@ -804,24 +829,24 @@
 			}
 		},
 		"node_modules/volar-service-pug": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-pug/-/volar-service-pug-0.0.62.tgz",
-			"integrity": "sha512-C0/O8uGnRfijWKE0zFXxJ/o7BbLebzretsEaiMkvBDIxm5oe7HRDzQr6CgknV/WVgiohZ74v+0CwBPl2YmcPUQ==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-pug/-/volar-service-pug-0.0.64.tgz",
+			"integrity": "sha512-rVJ2ySENJFPzzEr4fVlC81ANR4dTh3Axr6Az56KyZ5GV0C9yRk5QqCj5+eOYb2GSoVtnEbzOyYpDTRSuH++lfA==",
 			"license": "MIT",
 			"dependencies": {
 				"@volar/language-service": "~2.4.0",
 				"muggle-string": "^0.4.1",
 				"pug-lexer": "^5.0.1",
 				"pug-parser": "^6.0.0",
-				"volar-service-html": "0.0.62",
+				"volar-service-html": "0.0.64",
 				"vscode-html-languageservice": "^5.3.0",
 				"vscode-languageserver-textdocument": "^1.0.11"
 			}
 		},
 		"node_modules/volar-service-pug-beautify": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-pug-beautify/-/volar-service-pug-beautify-0.0.62.tgz",
-			"integrity": "sha512-dAFNuNEwTnnVthYoNJhoStwhf/PojzglwCrdhOb2nBegTG3xXMWRFmQzb0JfIlt2wq2wfUq5j+JJswgSD3KluQ==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-pug-beautify/-/volar-service-pug-beautify-0.0.64.tgz",
+			"integrity": "sha512-HNVTYGjGKaUkvryCQvhN/kYZ6aP6I1ySECMA7I8SpMqraYN/BDKI185tsRsm5tGmPrEyCgRDKn/GGIAsSj7I7A==",
 			"license": "MIT",
 			"dependencies": {
 				"@johnsoncodehk/pug-beautify": "^0.2.2"
@@ -836,14 +861,14 @@
 			}
 		},
 		"node_modules/volar-service-typescript": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-typescript/-/volar-service-typescript-0.0.62.tgz",
-			"integrity": "sha512-p7MPi71q7KOsH0eAbZwPBiKPp9B2+qrdHAd6VY5oTo9BUXatsOAdakTm9Yf0DUj6uWBAaOT01BSeVOPwucMV1g==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-typescript/-/volar-service-typescript-0.0.64.tgz",
+			"integrity": "sha512-FN2H97iqjR1id8AM4fH7lTXuTx2on9zD6QlUFllaiHKqgNrEITlQwm/9Ujrd9ST7MUzhgIKyUsa2WlanX9kkMg==",
 			"license": "MIT",
 			"dependencies": {
 				"path-browserify": "^1.0.1",
 				"semver": "^7.6.2",
-				"typescript-auto-import-cache": "^0.3.3",
+				"typescript-auto-import-cache": "^0.3.5",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-nls": "^5.2.0",
 				"vscode-uri": "^3.0.8"
@@ -858,9 +883,9 @@
 			}
 		},
 		"node_modules/volar-service-typescript-twoslash-queries": {
-			"version": "0.0.62",
-			"resolved": "https://registry.npmjs.org/volar-service-typescript-twoslash-queries/-/volar-service-typescript-twoslash-queries-0.0.62.tgz",
-			"integrity": "sha512-KxFt4zydyJYYI0kFAcWPTh4u0Ha36TASPZkAnNY784GtgajerUqM80nX/W1d0wVhmcOFfAxkVsf/Ed+tiYU7ng==",
+			"version": "0.0.64",
+			"resolved": "https://registry.npmjs.org/volar-service-typescript-twoslash-queries/-/volar-service-typescript-twoslash-queries-0.0.64.tgz",
+			"integrity": "sha512-DQlArCVUwbH3Ym0Uc/qSrgus/ngQa4LbTNbLsIkWMovxwziPA1c2yCFFY7a6s4Qs8pPXO757ryu99IeX0UK+4w==",
 			"license": "MIT",
 			"dependencies": {
 				"vscode-uri": "^3.0.8"
@@ -875,40 +900,40 @@
 			}
 		},
 		"node_modules/vscode-css-languageservice": {
-			"version": "6.3.2",
-			"resolved": "https://registry.npmjs.org/vscode-css-languageservice/-/vscode-css-languageservice-6.3.2.tgz",
-			"integrity": "sha512-GEpPxrUTAeXWdZWHev1OJU9lz2Q2/PPBxQ2TIRmLGvQiH3WZbqaNoute0n0ewxlgtjzTW3AKZT+NHySk5Rf4Eg==",
+			"version": "6.3.7",
+			"resolved": "https://registry.npmjs.org/vscode-css-languageservice/-/vscode-css-languageservice-6.3.7.tgz",
+			"integrity": "sha512-5TmXHKllPzfkPhW4UE9sODV3E0bIOJPOk+EERKllf2SmAczjfTmYeq5txco+N3jpF8KIZ6loj/JptpHBQuVQRA==",
 			"license": "MIT",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
 				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "3.17.5",
-				"vscode-uri": "^3.0.8"
+				"vscode-uri": "^3.1.0"
 			}
 		},
 		"node_modules/vscode-html-languageservice": {
-			"version": "5.3.1",
-			"resolved": "https://registry.npmjs.org/vscode-html-languageservice/-/vscode-html-languageservice-5.3.1.tgz",
-			"integrity": "sha512-ysUh4hFeW/WOWz/TO9gm08xigiSsV/FOAZ+DolgJfeLftna54YdmZ4A+lIn46RbdO3/Qv5QHTn1ZGqmrXQhZyA==",
+			"version": "5.5.1",
+			"resolved": "https://registry.npmjs.org/vscode-html-languageservice/-/vscode-html-languageservice-5.5.1.tgz",
+			"integrity": "sha512-/ZdEtsZ3OiFSyL00kmmu7crFV9KwWR+MgpzjsxO60DQH7sIfHZM892C/E4iDd11EKocr+NYuvOA4Y7uc3QzLEA==",
 			"license": "MIT",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
 				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "^3.17.5",
-				"vscode-uri": "^3.0.8"
+				"vscode-uri": "^3.1.0"
 			}
 		},
 		"node_modules/vscode-json-languageservice": {
-			"version": "5.4.3",
-			"resolved": "https://registry.npmjs.org/vscode-json-languageservice/-/vscode-json-languageservice-5.4.3.tgz",
-			"integrity": "sha512-NVSEQDloP9NYccuqKg4eI46kutZpwucBY4csBB6FCxbM7AZVoBt0oxTItPVA+ZwhnG1bg/fmiBRAwcGJyNQoPA==",
+			"version": "5.6.1",
+			"resolved": "https://registry.npmjs.org/vscode-json-languageservice/-/vscode-json-languageservice-5.6.1.tgz",
+			"integrity": "sha512-IQIURBF2VMKBdWcMunbHSI3G2WmJ9H7613E1hRxIXX7YsAPSdBxnEiIUrTnsSW/3fk+QW1kfsvSigqgAFYIYtg==",
 			"license": "MIT",
 			"dependencies": {
 				"@vscode/l10n": "^0.0.18",
 				"jsonc-parser": "^3.3.1",
 				"vscode-languageserver-textdocument": "^1.0.12",
 				"vscode-languageserver-types": "^3.17.5",
-				"vscode-uri": "^3.0.8"
+				"vscode-uri": "^3.1.0"
 			}
 		},
 		"node_modules/vscode-json-languageservice/node_modules/jsonc-parser": {
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index f8fe74571342..a6b89b17315d 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,20 +6,22 @@
 
 buildNpmPackage rec {
   pname = "vue-language-server";
-  version = "2.2.8";
+  version = "3.0.1";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@vue/language-server/-/language-server-${version}.tgz";
-    hash = "sha256-bgec/0/QmuDd7Nh+LdYnmb95ss6Hv685Nf7XNONOTcs=";
+    hash = "sha256-kSJgE94O1qYdd/YoRex8CJSprS15PpboTzChKnYj2nE=";
   };
 
-  npmDepsHash = "sha256-GqIIVS5I21uF2JIUTNs6tkbII6KQ/2xnDoXaTYxahME=";
+  npmDepsHash = "sha256-S1kmTeReoAn428HaHQbwFzQg75rQNFVKVT1HT9m+7K4=";
+  forceGitDeps = true;
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
   '';
 
   dontNpmBuild = true;
+  makeCacheWritable = true;
 
   passthru.updateScript = ./update.sh;
 
