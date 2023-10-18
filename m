From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `iosevka` (with custom build plan)
Date: Wed, 18 Oct 2023 21:18:17 +0000
Message-ID: <261820.c1769336124@nixpkgs.nixlore.dev>
In-Reply-To: <261820@nixpkgs.nixlore.dev>
References: <261820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261820#issuecomment-1769336124
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Mac, so I can't test things, but the following patch should fix things:
```patch
From d55ffa42ffecdf2250254885e1886e39702e267a Mon Sep 17 00:00:00 2001
From: Florian Warzecha <liketechnik@disroot.org>
Date: Wed, 18 Oct 2023 23:14:06 +0200
Subject: [PATCH] nodejs: fix build on darwin architectures

---
 pkgs/development/web/nodejs/nodejs.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/web/nodejs/nodejs.nix b/pkgs/development/web/nodejs/nodejs.nix
index 8b615a55dd3a..bbb4ca93b601 100644
--- a/pkgs/development/web/nodejs/nodejs.nix
+++ b/pkgs/development/web/nodejs/nodejs.nix
@@ -120,6 +120,11 @@ let

     inherit patches;

+    postPatch = ''
+      chmod +x ./gyp-mac-tool
+      patchShebangs ./gyp-mac-tool
+    '';
+
     doCheck = lib.versionAtLeast version "16"; # some tests fail on v14

     # Some dependencies required for tools/doc/node_modules (and therefore
--
2.42.0
```
---

For `python3.pkgs.gyp` the afaict same issue has been fixed in https://github.com/NixOS/nixpkgs/pull/248708/files .
