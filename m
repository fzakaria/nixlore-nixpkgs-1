From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vue-language-server: 2.1.6 -> 2.1.10
Date: Thu, 21 Nov 2024 18:14:37 +0000
Message-ID: <357954.patch.453c0fbb1e28@nixpkgs.nixlore.dev>
In-Reply-To: <357954@nixpkgs.nixlore.dev>
References: <357954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357954/commits/453c0fbb1e2876d5b54c48eea9843a8d3a48da3e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vu/vue-language-server/package-lock.json  | 228 ++++++++----------
 .../vu/vue-language-server/package.nix        |   6 +-
 2 files changed, 109 insertions(+), 125 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package-lock.json b/pkgs/by-name/vu/vue-language-server/package-lock.json
index 5bbcd52f51e6..3eb6b2c4f3e7 100644
--- a/pkgs/by-name/vu/vue-language-server/package-lock.json
+++ b/pkgs/by-name/vu/vue-language-server/package-lock.json
@@ -1,20 +1,20 @@
 {
 	"name": "@vue/language-server",
-	"version": "2.1.6",
+	"version": "2.1.10",
 	"lockfileVersion": 3,
 	"requires": true,
 	"packages": {
 		"": {
 			"name": "@vue/language-server",
-			"version": "2.1.6",
+			"version": "2.1.10",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.1",
-				"@volar/language-server": "~2.4.1",
-				"@volar/test-utils": "~2.4.1",
-				"@vue/language-core": "2.1.6",
-				"@vue/language-service": "2.1.6",
-				"@vue/typescript-plugin": "2.1.6",
+				"@volar/language-core": "~2.4.8",
+				"@volar/language-server": "~2.4.8",
+				"@volar/test-utils": "~2.4.8",
+				"@vue/language-core": "2.1.10",
+				"@vue/language-service": "2.1.10",
+				"@vue/typescript-plugin": "2.1.10",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-uri": "^3.0.8"
 			},
@@ -23,30 +23,30 @@
 			}
 		},
 		"node_modules/@babel/helper-string-parser": {
-			"version": "7.24.8",
-			"resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.24.8.tgz",
-			"integrity": "sha512-pO9KhhRcuUyGnJWwyEgnRJTSIZHiT+vMD0kPeD+so0l7mxkMT19g3pjY9GTnHySck/hDzq+dtW/4VgnMkippsQ==",
+			"version": "7.25.9",
+			"resolved": "https://registry.npmjs.org/@babel/helper-string-parser/-/helper-string-parser-7.25.9.tgz",
+			"integrity": "sha512-4A/SCr/2KLd5jrtOMFzaKjVtAei3+2r/NChoBNoZ3EyP/+GlhoaEGoWOZUmFmoITP7zOJyHIMm+DYRd8o3PvHA==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=6.9.0"
 			}
 		},
 		"node_modules/@babel/helper-validator-identifier": {
-			"version": "7.24.7",
-			"resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.24.7.tgz",
-			"integrity": "sha512-rR+PBcQ1SMQDDyF6X0wxtG8QyLCgUB0eRAGguqRLfkCA87l7yAP7ehq8SNj96OOGTO8OBV70KhuFYcIkHXOg0w==",
+			"version": "7.25.9",
+			"resolved": "https://registry.npmjs.org/@babel/helper-validator-identifier/-/helper-validator-identifier-7.25.9.tgz",
+			"integrity": "sha512-Ed61U6XJc3CVRfkERJWDz4dJwKe7iLmmJsbOGu9wSloNSFttHV0I8g6UAgb7qnK5ly5bGLPd4oXZlxCdANBOWQ==",
 			"license": "MIT",
 			"engines": {
 				"node": ">=6.9.0"
 			}
 		},
 		"node_modules/@babel/parser": {
-			"version": "7.25.6",
-			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.25.6.tgz",
-			"integrity": "sha512-trGdfBdbD0l1ZPmcJ83eNxB9rbEax4ALFTF7fN386TMYbeCQbyme5cOEXQhbGXKebwGaB/J52w1mrklMcbgy6Q==",
+			"version": "7.26.2",
+			"resolved": "https://registry.npmjs.org/@babel/parser/-/parser-7.26.2.tgz",
+			"integrity": "sha512-DWMCZH9WA4Maitz2q21SRKHo9QXZxkDsbNZoVD62gusNtNBBqDg9i7uOhASfTfIGNzW+O+r7+jAlM8dwphcJKQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/types": "^7.25.6"
+				"@babel/types": "^7.26.0"
 			},
 			"bin": {
 				"parser": "bin/babel-parser.js"
@@ -56,14 +56,13 @@
 			}
 		},
 		"node_modules/@babel/types": {
-			"version": "7.25.6",
-			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.25.6.tgz",
-			"integrity": "sha512-/l42B1qxpG6RdfYf343Uw1vmDjeNhneUXtzhojE7pDgfpEypmRhI6j1kr17XCVv4Cgl9HdAiQY2x0GwKm7rWCw==",
+			"version": "7.26.0",
+			"resolved": "https://registry.npmjs.org/@babel/types/-/types-7.26.0.tgz",
+			"integrity": "sha512-Z/yiTPj+lDVnF7lWeKCIJzaIkI0vYO87dMpZ4bg4TDrFe4XXLFWL1TbXU27gBP3QccxV9mZICCrnjnYlJjXHOA==",
 			"license": "MIT",
 			"dependencies": {
-				"@babel/helper-string-parser": "^7.24.8",
-				"@babel/helper-validator-identifier": "^7.24.7",
-				"to-fast-properties": "^2.0.0"
+				"@babel/helper-string-parser": "^7.25.9",
+				"@babel/helper-validator-identifier": "^7.25.9"
 			},
 			"engines": {
 				"node": ">=6.9.0"
@@ -131,23 +130,23 @@
 			"license": "MIT"
 		},
 		"node_modules/@volar/language-core": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.2.tgz",
-			"integrity": "sha512-sONt5RLvLL1SlBdhyUSthZzuKePbJ7DwFFB9zT0eyWpDl+v7GXGh/RkPxxWaR22bIhYtTzp4Ka1MWatl/53Riw==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/language-core/-/language-core-2.4.10.tgz",
+			"integrity": "sha512-hG3Z13+nJmGaT+fnQzAkS0hjJRa2FCeqZt6Bd+oGNhUkQ+mTFsDETg5rqUTxyzIh5pSOGY7FHCWUS8G82AzLCA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/source-map": "2.4.2"
+				"@volar/source-map": "2.4.10"
 			}
 		},
 		"node_modules/@volar/language-server": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.2.tgz",
-			"integrity": "sha512-BoGGGar5kzWnCxv41nnpplPQz+ntHgOSYshxH7CqNo5DOz5R3WXtkDA6T6bOpt70JeejoNyk/5kINV8KGeI17Q==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/language-server/-/language-server-2.4.10.tgz",
+			"integrity": "sha512-odQsgrJh8hOXfxkSj/BSnpjThb2/KDhbxZnG/XAEx6E3QGDQv4hAOz9GWuKoNs0tkjgwphQGIwDMT1JYaTgRJw==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.2",
-				"@volar/language-service": "2.4.2",
-				"@volar/typescript": "2.4.2",
+				"@volar/language-core": "2.4.10",
+				"@volar/language-service": "2.4.10",
+				"@volar/typescript": "2.4.10",
 				"path-browserify": "^1.0.1",
 				"request-light": "^0.7.0",
 				"vscode-languageserver": "^9.0.1",
@@ -157,65 +156,59 @@
 			}
 		},
 		"node_modules/@volar/language-service": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.2.tgz",
-			"integrity": "sha512-tJAfl1RouBcSPfgY7ivV/CWH6G/cOzwflMUFnfR7qTLZht7azx4CwlndiyGiL7lGcnfi7OZBKXd8Oqy9jhKZCA==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/language-service/-/language-service-2.4.10.tgz",
+			"integrity": "sha512-VxUiWS11rnRzakkqw5x1LPhsz+RBfD0CrrFarLGW2/voliYXEdCuSOM3r8JyNRvMvP4uwhD38ccAdTcULQEAIQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.2",
+				"@volar/language-core": "2.4.10",
 				"vscode-languageserver-protocol": "^3.17.5",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/source-map": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.2.tgz",
-			"integrity": "sha512-qiGfGgeZ5DEarPX3S+HcFktFCjfDrFPCXKeXNbrlB7v8cvtPRm8YVwoXOdGG1NhaL5rMlv5BZPVQyu4EdWWIvA==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/source-map/-/source-map-2.4.10.tgz",
+			"integrity": "sha512-OCV+b5ihV0RF3A7vEvNyHPi4G4kFa6ukPmyVocmqm5QzOd8r5yAtiNvaPEjl8dNvgC/lj4JPryeeHLdXd62rWA==",
 			"license": "MIT"
 		},
 		"node_modules/@volar/test-utils": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.2.tgz",
-			"integrity": "sha512-h20hce1FZCvlgsLAi4YJLrhJU3s4TSnfxditd3TDXnAD8poYvlowfhUfvgCrzFDgnvlZXnCwlP8gM7QK67NSyA==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/test-utils/-/test-utils-2.4.10.tgz",
+			"integrity": "sha512-YkjqH9FfkewtS7MKdLo74C9QVpk4ab+0NdBOOnWXd77EtkaxLpEvIgZ2IX7LIi+RvlW8ucXpsYNNSORnzhR6AA==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.2",
-				"@volar/language-server": "2.4.2",
+				"@volar/language-core": "2.4.10",
+				"@volar/language-server": "2.4.10",
 				"vscode-languageserver-textdocument": "^1.0.11",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@volar/typescript": {
-			"version": "2.4.2",
-			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.2.tgz",
-			"integrity": "sha512-m2uZduhaHO1SZuagi30OsjI/X1gwkaEAC+9wT/nCNAtJ5FqXEkKvUncHmffG7ESDZPlFFUBK4vJ0D9Hfr+f2EA==",
+			"version": "2.4.10",
+			"resolved": "https://registry.npmjs.org/@volar/typescript/-/typescript-2.4.10.tgz",
+			"integrity": "sha512-F8ZtBMhSXyYKuBfGpYwqA5rsONnOwAVvjyE7KPYJ7wgZqo2roASqNWUnianOomJX5u1cxeRooHV59N0PhvEOgw==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "2.4.2",
+				"@volar/language-core": "2.4.10",
 				"path-browserify": "^1.0.1",
 				"vscode-uri": "^3.0.8"
 			}
 		},
 		"node_modules/@vscode/emmet-helper": {
-			"version": "2.9.3",
-			"resolved": "https://registry.npmjs.org/@vscode/emmet-helper/-/emmet-helper-2.9.3.tgz",
-			"integrity": "sha512-rB39LHWWPQYYlYfpv9qCoZOVioPCftKXXqrsyqN1mTWZM6dTnONT63Db+03vgrBbHzJN45IrgS/AGxw9iiqfEw==",
+			"version": "2.11.0",
+			"resolved": "https://registry.npmjs.org/@vscode/emmet-helper/-/emmet-helper-2.11.0.tgz",
+			"integrity": "sha512-QLxjQR3imPZPQltfbWRnHU6JecWTF1QSWhx3GAKQpslx7y3Dp6sIIXhKjiUJ/BR9FX8PVthjr9PD6pNwOJfAzw==",
 			"license": "MIT",
 			"dependencies": {
 				"emmet": "^2.4.3",
 				"jsonc-parser": "^2.3.0",
 				"vscode-languageserver-textdocument": "^1.0.1",
 				"vscode-languageserver-types": "^3.15.1",
-				"vscode-uri": "^2.1.2"
+				"vscode-uri": "^3.0.8"
 			}
 		},
-		"node_modules/@vscode/emmet-helper/node_modules/vscode-uri": {
-			"version": "2.1.2",
-			"resolved": "https://registry.npmjs.org/vscode-uri/-/vscode-uri-2.1.2.tgz",
-			"integrity": "sha512-8TEXQxlldWAuIODdukIb+TR5s+9Ds40eSJrw+1iDDA9IFORPjMELarNQE3myz5XIkWWpdprmJjm1/SxMlWOC8A==",
-			"license": "MIT"
-		},
 		"node_modules/@vscode/l10n": {
 			"version": "0.0.18",
 			"resolved": "https://registry.npmjs.org/@vscode/l10n/-/l10n-0.0.18.tgz",
@@ -223,26 +216,26 @@
 			"license": "MIT"
 		},
 		"node_modules/@vue/compiler-core": {
-			"version": "3.5.3",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.5.3.tgz",
-			"integrity": "sha512-adAfy9boPkP233NTyvLbGEqVuIfK/R0ZsBsIOW4BZNfb4BRpRW41Do1u+ozJpsb+mdoy80O20IzAsHaihRb5qA==",
+			"version": "3.5.13",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-core/-/compiler-core-3.5.13.tgz",
+			"integrity": "sha512-oOdAkwqUfW1WqpwSYJce06wvt6HljgY3fGeM9NcVA1HaYOij3mZG9Rkysn0OHuyUAGMbEbARIpsG+LPVlBJ5/Q==",
 			"license": "MIT",
 			"dependencies": {
 				"@babel/parser": "^7.25.3",
-				"@vue/shared": "3.5.3",
+				"@vue/shared": "3.5.13",
 				"entities": "^4.5.0",
 				"estree-walker": "^2.0.2",
 				"source-map-js": "^1.2.0"
 			}
 		},
 		"node_modules/@vue/compiler-dom": {
-			"version": "3.5.3",
-			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.5.3.tgz",
-			"integrity": "sha512-wnzFArg9zpvk/811CDOZOadJRugf1Bgl/TQ3RfV4nKfSPok4hi0w10ziYUQR6LnnBAUlEXYLUfZ71Oj9ds/+QA==",
+			"version": "3.5.13",
+			"resolved": "https://registry.npmjs.org/@vue/compiler-dom/-/compiler-dom-3.5.13.tgz",
+			"integrity": "sha512-ZOJ46sMOKUjO3e94wPdCzQ6P1Lx/vhp2RSvfaab88Ajexs0AHeV0uasYhi99WPaogmBlRHNRuly8xV75cNTMDA==",
 			"license": "MIT",
 			"dependencies": {
-				"@vue/compiler-core": "3.5.3",
-				"@vue/shared": "3.5.3"
+				"@vue/compiler-core": "3.5.13",
+				"@vue/shared": "3.5.13"
 			}
 		},
 		"node_modules/@vue/compiler-vue2": {
@@ -256,16 +249,16 @@
 			}
 		},
 		"node_modules/@vue/language-core": {
-			"version": "2.1.6",
-			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.1.6.tgz",
-			"integrity": "sha512-MW569cSky9R/ooKMh6xa2g1D0AtRKbL56k83dzus/bx//RDJk24RHWkMzbAlXjMdDNyxAaagKPRquBIxkxlCkg==",
+			"version": "2.1.10",
+			"resolved": "https://registry.npmjs.org/@vue/language-core/-/language-core-2.1.10.tgz",
+			"integrity": "sha512-DAI289d0K3AB5TUG3xDp9OuQ71CnrujQwJrQnfuZDwo6eGNf0UoRlPuaVNO+Zrn65PC3j0oB2i7mNmVPggeGeQ==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/language-core": "~2.4.1",
-				"@vue/compiler-dom": "^3.4.0",
+				"@volar/language-core": "~2.4.8",
+				"@vue/compiler-dom": "^3.5.0",
 				"@vue/compiler-vue2": "^2.7.16",
-				"@vue/shared": "^3.4.0",
-				"computeds": "^0.0.1",
+				"@vue/shared": "^3.5.0",
+				"alien-signals": "^0.2.0",
 				"minimatch": "^9.0.3",
 				"muggle-string": "^0.4.1",
 				"path-browserify": "^1.0.1"
@@ -280,19 +273,19 @@
 			}
 		},
 		"node_modules/@vue/language-service": {
-			"version": "2.1.6",
-			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.1.6.tgz",
-			"integrity": "sha512-FZ3Fn0MslS/fdBm0U2A/JUmq0HBtvkm/6OcHfw23mE7olm0yCAOV0i8xKqqbrwZeSDoEfk48zzTSEE9Zj6RmBg==",
-			"license": "MIT",
-			"dependencies": {
-				"@volar/language-core": "~2.4.1",
-				"@volar/language-service": "~2.4.1",
-				"@volar/typescript": "~2.4.1",
-				"@vue/compiler-dom": "^3.4.0",
-				"@vue/language-core": "2.1.6",
-				"@vue/shared": "^3.4.0",
-				"@vue/typescript-plugin": "2.1.6",
-				"computeds": "^0.0.1",
+			"version": "2.1.10",
+			"resolved": "https://registry.npmjs.org/@vue/language-service/-/language-service-2.1.10.tgz",
+			"integrity": "sha512-voNteQNU+mHUmyUEdHUpWZW5/kfLQxh1zHs98c5hw6XK6pNxJTghG/k4maka6y5WmfmMCKAsddBpD9kZ7lyAlg==",
+			"license": "MIT",
+			"dependencies": {
+				"@volar/language-core": "~2.4.8",
+				"@volar/language-service": "~2.4.8",
+				"@volar/typescript": "~2.4.8",
+				"@vue/compiler-dom": "^3.5.0",
+				"@vue/language-core": "2.1.10",
+				"@vue/shared": "^3.5.0",
+				"@vue/typescript-plugin": "2.1.10",
+				"alien-signals": "^0.2.0",
 				"path-browserify": "^1.0.1",
 				"volar-service-css": "0.0.62",
 				"volar-service-emmet": "0.0.62",
@@ -308,20 +301,20 @@
 			}
 		},
 		"node_modules/@vue/shared": {
-			"version": "3.5.3",
-			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.5.3.tgz",
-			"integrity": "sha512-Jp2v8nylKBT+PlOUjun2Wp/f++TfJVFjshLzNtJDdmFJabJa7noGMncqXRM1vXGX+Yo2V7WykQFNxusSim8SCA==",
+			"version": "3.5.13",
+			"resolved": "https://registry.npmjs.org/@vue/shared/-/shared-3.5.13.tgz",
+			"integrity": "sha512-/hnE/qP5ZoGpol0a5mDi45bOd7t3tjYJBjsgCsivow7D48cJeV5l05RD82lPqi7gRiphZM37rnhW1l6ZoCNNnQ==",
 			"license": "MIT"
 		},
 		"node_modules/@vue/typescript-plugin": {
-			"version": "2.1.6",
-			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.1.6.tgz",
-			"integrity": "sha512-FGwinnIuwZPELbRPZmtA+G4YyLT+lxjGSZQpNvgrzvy3MZBJZzm4UU87DIA7Lb2xbbYpTMAM6P6TAWwioCNZIg==",
+			"version": "2.1.10",
+			"resolved": "https://registry.npmjs.org/@vue/typescript-plugin/-/typescript-plugin-2.1.10.tgz",
+			"integrity": "sha512-NrS3BB3l5vuZHU4Vp8l9TbT5pC7VjBfwZKqc24dAXF3Z+dJyGs4mcC3zo59gUggLMQSah8mdXj8xqEfMkrps8w==",
 			"license": "MIT",
 			"dependencies": {
-				"@volar/typescript": "~2.4.1",
-				"@vue/language-core": "2.1.6",
-				"@vue/shared": "^3.4.0"
+				"@volar/typescript": "~2.4.8",
+				"@vue/language-core": "2.1.10",
+				"@vue/shared": "^3.5.0"
 			}
 		},
 		"node_modules/acorn": {
@@ -336,6 +329,12 @@
 				"node": ">=0.4.0"
 			}
 		},
+		"node_modules/alien-signals": {
+			"version": "0.2.2",
+			"resolved": "https://registry.npmjs.org/alien-signals/-/alien-signals-0.2.2.tgz",
+			"integrity": "sha512-cZIRkbERILsBOXTQmMrxc9hgpxglstn69zm+F1ARf4aPAzdAFYd6sBq87ErO0Fj3DV94tglcyHG5kQz9nDC/8A==",
+			"license": "MIT"
+		},
 		"node_modules/balanced-match": {
 			"version": "1.0.2",
 			"resolved": "https://registry.npmjs.org/balanced-match/-/balanced-match-1.0.2.tgz",
@@ -379,12 +378,6 @@
 				"is-regex": "^1.0.3"
 			}
 		},
-		"node_modules/computeds": {
-			"version": "0.0.1",
-			"resolved": "https://registry.npmjs.org/computeds/-/computeds-0.0.1.tgz",
-			"integrity": "sha512-7CEBgcMjVmitjYo5q8JTJVra6X5mQ20uTThdK+0kR7UEaDrAWEQcRiBtWJzga4eRpP6afNwwLsX2SET2JhVB1Q==",
-			"license": "MIT"
-		},
 		"node_modules/de-indent": {
 			"version": "1.0.2",
 			"resolved": "https://registry.npmjs.org/de-indent/-/de-indent-1.0.2.tgz",
@@ -409,9 +402,9 @@
 			}
 		},
 		"node_modules/emmet": {
-			"version": "2.4.7",
-			"resolved": "https://registry.npmjs.org/emmet/-/emmet-2.4.7.tgz",
-			"integrity": "sha512-O5O5QNqtdlnQM2bmKHtJgyChcrFMgQuulI+WdiOw2NArzprUqqxUW6bgYtKvzKgrsYpuLWalOkdhNP+1jluhCA==",
+			"version": "2.4.11",
+			"resolved": "https://registry.npmjs.org/emmet/-/emmet-2.4.11.tgz",
+			"integrity": "sha512-23QPJB3moh/U9sT4rQzGgeyyGIrcM+GH5uVYg2C6wZIxAIJq7Ng3QLT79tl8FUwDXhyq9SusfknOrofAKqvgyQ==",
 			"license": "MIT",
 			"workspaces": [
 				"./packages/scanner",
@@ -706,23 +699,14 @@
 			}
 		},
 		"node_modules/source-map-js": {
-			"version": "1.2.0",
-			"resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.0.tgz",
-			"integrity": "sha512-itJW8lvSA0TXEphiRoawsCksnlf8SyvmFzIhltqAHluXd88pkCd+cXJVHTDwdCr0IzwptSm035IHQktUu1QUMg==",
+			"version": "1.2.1",
+			"resolved": "https://registry.npmjs.org/source-map-js/-/source-map-js-1.2.1.tgz",
+			"integrity": "sha512-UXWMKhLOwVKb728IUtQPXxfYU+usdybtUrK/8uGE8CQMvrhOpwvzDBwj0QhSL7MQc7vIsISBG8VQ8+IDQxpfQA==",
 			"license": "BSD-3-Clause",
 			"engines": {
 				"node": ">=0.10.0"
 			}
 		},
-		"node_modules/to-fast-properties": {
-			"version": "2.0.0",
-			"resolved": "https://registry.npmjs.org/to-fast-properties/-/to-fast-properties-2.0.0.tgz",
-			"integrity": "sha512-/OaKK0xYrs3DmxRYqL/yDc+FxFUVYhDlXMhRmv3z915w2HF1tnN1omB354j8VUGO/hbRzyD6Y3sA7v7GS/ceog==",
-			"license": "MIT",
-			"engines": {
-				"node": ">=4"
-			}
-		},
 		"node_modules/token-stream": {
 			"version": "1.0.0",
 			"resolved": "https://registry.npmjs.org/token-stream/-/token-stream-1.0.0.tgz",
@@ -730,9 +714,9 @@
 			"license": "MIT"
 		},
 		"node_modules/typescript-auto-import-cache": {
-			"version": "0.3.3",
-			"resolved": "https://registry.npmjs.org/typescript-auto-import-cache/-/typescript-auto-import-cache-0.3.3.tgz",
-			"integrity": "sha512-ojEC7+Ci1ij9eE6hp8Jl9VUNnsEKzztktP5gtYNRMrTmfXVwA1PITYYAkpxCvvupdSYa/Re51B6KMcv1CTZEUA==",
+			"version": "0.3.5",
+			"resolved": "https://registry.npmjs.org/typescript-auto-import-cache/-/typescript-auto-import-cache-0.3.5.tgz",
+			"integrity": "sha512-fAIveQKsoYj55CozUiBoj4b/7WpN0i4o74wiGY5JVUEoD0XiqDk1tJqTEjgzL2/AizKQrXxyRosSebyDzBZKjw==",
 			"license": "MIT",
 			"dependencies": {
 				"semver": "^7.3.8"
diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index c45906517a0d..e06cee3f7df4 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -6,14 +6,14 @@
 
 buildNpmPackage rec {
   pname = "vue-language-server";
-  version = "2.1.6";
+  version = "2.1.10";
 
   src = fetchurl {
     url = "https://registry.npmjs.org/@vue/language-server/-/language-server-${version}.tgz";
-    hash = "sha256-/bwfssKZRwVLojAC5cQsXsb9qXxzBshFwdezRPr65AY=";
+    hash = "sha256-xf8EzFGNelC0ebW2jYUBWBZ/tYUHMenv1WlGbpvIVhY=";
   };
 
-  npmDepsHash = "sha256-8Aq+b6yafFhhpjy4MB+CMgEwetUickRkjWTobsUoGmY=";
+  npmDepsHash = "sha256-mbHNdTe2OUu64rZ9/8MWmiSG8RxNcjduT2Wm6znS830=";
 
   postPatch = ''
     ln -s ${./package-lock.json} package-lock.json
