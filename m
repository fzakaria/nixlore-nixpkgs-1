From: "rennsax" <rennsax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xmake: 2.9.4 -> 2.9.5
Date: Thu, 26 Sep 2024 09:22:16 +0000
Message-ID: <343185.c2376416292@nixpkgs.nixlore.dev>
In-Reply-To: <343185@nixpkgs.nixlore.dev>
References: <343185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343185#issuecomment-2376416292
X-GitHub-Login: rennsax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Find the reason and a related post: https://github.com/NixOS/nixpkgs/pull/338695

`utimensat` requires macOS SDK >= 10.13 but Nixpkgs will stick to 10.12.2 for `x86_64-darwin` until the release of 25.05.

Solution: https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/platform-notes.chapter.md

```diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fb008387e5c..50305ee41136 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18916,7 +18916,7 @@ with pkgs;
 
   webdis = callPackage ../development/tools/database/webdis { };
 
-  xmake = callPackage ../development/tools/build-managers/xmake {
+  xmake = darwin.apple_sdk_11_0.callPackage ../development/tools/build-managers/xmake {
     inherit (darwin.apple_sdk.frameworks) CoreServices;
   };
```

@wineee Add a new commit, or rebase and override the old commits?
