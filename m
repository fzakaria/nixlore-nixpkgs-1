From: "Roeland van Houte" <roeland.vanhoute@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Prevent Playwright being downloaded during build of the package
Date: Tue, 24 Jun 2025 11:48:46 +0000
Message-ID: <419538.patch.49712382c18a@nixpkgs.nixlore.dev>
In-Reply-To: <419538@nixpkgs.nixlore.dev>
References: <419538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419538/commits/49712382c18ad3e685838c0c04e5e2cf2f003c3a
X-GitHub-Login: roelandvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the following error:
```
...
error: builder for '/nix/store/10zk098dm6s6wxj73a3vfd6bqklywbq9-promptfoo-0.115.1.drv' failed with exit code 1;
       last 25 log lines:
       > npm error }
       > npm error Error: unable to get local issuer certificate
       > npm error     at TLSSocket.onConnectSecure (node:_tls_wrap:1679:34)
       > npm error     at TLSSocket.emit (node:events:518:28)
       > npm error     at TLSSocket._finishInit (node:_tls_wrap:1078:8)
       > npm error     at ssl.onhandshakedone (node:_tls_wrap:864:12) {
       > npm error   code: 'UNABLE_TO_GET_ISSUER_CERT_LOCALLY'
       > npm error }
       > npm error /private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/index.js:1096
       > npm error       throw new Error(`Failed to download ${title}, caused by
       > npm error             ^
       > npm error
       > npm error Error: Failed to download Chromium 136.0.7103.25 (playwright build v1169), caused by
       > npm error Error: Download failure, code=1
       > npm error     at ChildProcess.<anonymous> (/private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/browserFetcher.js:94:32)
       > npm error     at ChildProcess.emit (node:events:518:28)
       > npm error     at ChildProcess._handle.onexit (node:internal/child_process:293:12)
       > npm error     at /private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/index.js:1096:13
       > npm error     at async Registry._downloadExecutable (/private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/index.js:1095:5)
       > npm error     at async Registry.install (/private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/index.js:989:9)
       > npm error     at async installBrowsersForNpmInstall (/private/tmp/nix-build-promptfoo-0.115.1.drv-0/source/node_modules/playwright-core/lib/server/registry/index.js:1220:3)
       > npm error
       > npm error Node.js v22.14.0
       > npm error Log files were not written due to an error writing to the directory: /nix/store/k6gxiw6p3rfy2xwv1r2z1z5za4sr8r15-promptfoo-0.115.1-npm-deps/_logs
       > npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal
       For full logs, run 'nix log /nix/store/10zk098dm6s6wxj73a3vfd6bqklywbq9-promptfoo-0.115.1.drv'.
```
---
 pkgs/by-name/pr/promptfoo/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index f21e40a19942..06f18754f618 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -27,4 +27,7 @@ buildNpmPackage rec {
     license = licenses.mit;
     maintainers = [ maintainers.nathanielbrough ];
   };
+
+   # Prevent Playwright download as that will cause the package build to fail
+  PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
 }
