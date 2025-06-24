From: "Roeland van Houte" <roeland.vanhoute@shopify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove broken symlinks after install and prior to packaging
Date: Tue, 24 Jun 2025 11:48:47 +0000
Message-ID: <419538.patch.040bcb506d9d@nixpkgs.nixlore.dev>
In-Reply-To: <419538@nixpkgs.nixlore.dev>
References: <419538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419538/commits/040bcb506d9d168d96d54fd3ed6a1789b18e4e5b
X-GitHub-Login: roelandvh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This solves the following error:
```
...
error: builder for '/nix/store/jjn5jckyrbbf1lbl7sy3jylhkvckg6vl-promptfoo-0.115.1.drv' failed with exit code 1;
       last 25 log lines:
       > patching script interpreter paths in node_modules
       > node_modules/better-sqlite3/build/gyp-mac-tool: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/vfdk6q81hdjqjfiqz8f92hibdck3kmn6-python3-3.12.10/bin/python3"
       > Finished npmConfigHook
       > patchPhase completed in 38 seconds
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: installPhase
       > Executing npmInstallHook
       >
       > up to date, audited 748 packages in 9s
       >
       > 87 packages are looking for funding
       >   run `npm fund` for details
       >
       > found 0 vulnerabilities
       > Finished npmInstallHook
       > Running phase: fixupPhase
       > checking for references to /private/tmp/nix-build-promptfoo-0.115.1.drv-0/ in /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1...
       > patching script interpreter paths in /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1
       > ERROR: noBrokenSymlinks: the symlink /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1/lib/node_modules/promptfoo/node_modules/app points to a missing target: /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1/lib/node_modules/promptfoo/src/app
       > ERROR: noBrokenSymlinks: the symlink /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1/lib/node_modules/promptfoo/node_modules/promptfoo-docs points to a missing target: /nix/store/p8ps9pmbm3mkgjh1z5y250wpdcwfwcrw-promptfoo-0.115.1/lib/node_modules/promptfoo/site
       > ERROR: noBrokenSymlinks: found 2 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
       For full logs, run 'nix log /nix/store/jjn5jckyrbbf1lbl7sy3jylhkvckg6vl-promptfoo-0.115.1.drv'.
```
---
 pkgs/by-name/pr/promptfoo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/pr/promptfoo/package.nix b/pkgs/by-name/pr/promptfoo/package.nix
index 06f18754f618..7c32b796ab4f 100644
--- a/pkgs/by-name/pr/promptfoo/package.nix
+++ b/pkgs/by-name/pr/promptfoo/package.nix
@@ -30,4 +30,10 @@ buildNpmPackage rec {
 
    # Prevent Playwright download as that will cause the package build to fail
   PLAYWRIGHT_SKIP_BROWSER_DOWNLOAD = "1";
+
+  # Remove broken symlinks after installation
+  postInstall = ''
+    rm -f $out/lib/node_modules/promptfoo/node_modules/app
+    rm -f $out/lib/node_modules/promptfoo/node_modules/promptfoo-docs
+  '';
 }
