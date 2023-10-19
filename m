From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Thu, 19 Oct 2023 13:38:10 +0000
Message-ID: <261820.c1771009702@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1771009702
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying that out and searching for the file :)

In the meantime, I found out that the node build process automatically generates that executable during the build process. The following patch changes the base file used for generation instead:
```
From 13cc1da2e15995f3012831275fff76b34199e26a Mon Sep 17 00:00:00 2001
From: Florian Warzecha <liketechnik@disroot.org>
Date: Wed, 18 Oct 2023 23:14:06 +0200
Subject: [PATCH] nodejs: fix build on darwin architectures

---
 pkgs/development/web/nodejs/nodejs.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8b615a55dd3a..5b8ef9b84bd3 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -120,6 +120,13 @@ let

     inherit patches;

+    postPatch = ''
+      chmod +x deps/npm/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py
+      chmod +x tools/gyp/pylib/gyp/mac_tool.py
+      patchShebangs --build deps/npm/node_modules/node-gyp/gyp/pylib/gyp/mac_tool.py
+      patchShebangs --build tools/gyp/pylib/gyp/mac_tool.py
+    '';
+
     doCheck = lib.versionAtLeast version "16"; # some tests fail on v14

     # Some dependencies required for tools/doc/node_modules (and therefore
--
2.42.0
```
