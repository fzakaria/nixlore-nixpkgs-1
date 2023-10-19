From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Thu, 19 Oct 2023 16:16:21 +0000
Message-ID: <261820.c1771314065@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1771314065
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wrt failing test with the patch above, this is Nix on Darwin with `sandbox = yes`, so I assume that there may be some local networking restrictions (i.e. `__darwinAllowLocalNetworking`)?

Edit:

The following patch should fix the issue, and it doesn’t look like patched shebang leaks to the derivation output.
```patch
From 11ba0ba3672f42fcb5a439fb7bcd954579558bb2 Mon Sep 17 00:00:00 2001
From: Ivan Trubach <mr.trubach@icloud.com>
Date: Thu, 19 Oct 2023 21:20:15 +0300
Subject: [PATCH] nodejs: fix sandboxed build on darwin

---
 pkgs/development/web/nodejs/nodejs.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8b615a55dd3a..69f0cb3afc50 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -120,6 +120,15 @@ let
 
     inherit patches;
 
+    # Used at build time, but not copied to the output, so we should not get
+    # Python reference in the output.
+    # See also https://github.com/NixOS/nixpkgs/issues/261820
+    postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+      patchShebangs --build tools/gyp/pylib/gyp/mac_tool.py
+    '';
+
+    __darwinAllowLocalNetworking = true; # for tests
+
     doCheck = lib.versionAtLeast version "16"; # some tests fail on v14
 
     # Some dependencies required for tools/doc/node_modules (and therefore
```
