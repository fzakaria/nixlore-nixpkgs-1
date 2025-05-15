From: "aMOPel" <momoPFL@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/22] doc: added more info and fixed a bug
Date: Thu, 15 May 2025 19:12:24 +0000
Message-ID: <407434.patch.32a9eaae701b@nixpkgs.nixlore.dev>
In-Reply-To: <407434@nixpkgs.nixlore.dev>
References: <407434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407434/commits/32a9eaae701b6cbe7a29cfb9f8b9d950c6feb0dd
X-GitHub-Login: aMOPel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../javascript.section.md                     | 27 +++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index d3458f85b435..91d2ee0d551a 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -912,13 +912,33 @@ Related options:
 : _Default:_ `[ "--allow-scripts" "--frozen" ]` for `buildDenoDeps` (`"--cached-only"` is filtered out)
 
 ::: {.tip}
-If you receive and error like this:
+If you receive errors like these:
 
 ```
 error: The lockfile is out of date. Run `deno install --frozen=false`, or rerun with `--frozen=false` to update it.
 ```
 
-This can happen due to the `deno install` command deducing different packages, than what the actual package needs.
+or
+
+```
+error: Import '<url>' failed.
+    0: error sending request for url (<url>): client error (Connect): dns error: failed to lookup address information: Temporary failure in name resolution: failed to lookup address information:Temporary failure in name resolution
+    1: client error (Connect)
+    2: dns error: failed to lookup address information: Temporary failure in name resolution
+    3: failed to lookup address information: Temporary failure in name resolution
+    at file:///build/source/src/lib/helpers/verifyRequest.ts:2:21
+build for <your-package> failed in buildPhase with exit code 1
+```
+
+or
+
+```
+error: Specifier not found in cache: "<url>", --cached-only is specified.
+
+ERROR: deno failed to install dependencies
+```
+
+This can happen due to the `deno install` command deducing different packages than what the actual package needs.
 
 To fix this, add the entrypoint to the install flags:
 
@@ -931,6 +951,9 @@ buildDenoPackage {
   src = nix-gitignore.gitignoreSource [ ] ./.;
   binaryEntrypointPath = "main.ts";
   denoInstallFlags = [
+    "--allow-scripts"
+    "--frozen"
+    "--cached-only"
     "--entrypoint"
     "<path/to/entrypoint/script>"
   ];
