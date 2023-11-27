From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: vscode extension ms-dotnettools.csdevkit
Date: Mon, 27 Nov 2023 14:17:47 +0000
Message-ID: <270423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270423
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

C# Dev Kit helps you manage your code with a solution explorer and test your code with integrated unit test discovery and execution.

Builds on top of [ms-dotnettools.csharp which is already packaged](https://github.com/NixOS/nixpkgs/blob/51357572f2bf7df8241df858a40e6b9a0a159704/pkgs/applications/editors/vscode/extensions/ms-dotnettools.csharp/default.nix).

I tried:
```
  (pkgs.vscode-utils.buildVscodeMarketplaceExtension {
    mktplcRef = { 
      name = "csdevkit";
      publisher = "ms-dotnettools"; 
      version = "1.1.12"; 
      sha256 = "sha256-otdTCATJ277gBLVL1UvsO3xdT4+7c9U5bwRqgFSPxMw=";
    };
  })
```
but it fails to build:
```
> unpacking sources
> unpacking source archive /nix/store/zfrdm3ms0svi0xivfcrlzmwpc31ly5cc-ms-dotnettools-csdevkit.zip
> unpacker produced multiple directories
```
I have no idea about vscode extension packaging.

Plus, like many other vscode extensions, it cannot be installed directly from the marketplace because it tries to write to the nix store:
```
2023-11-27 14:28:16.971 [error] EROFS
2023-11-27 14:29:49.568 [error] Extract: ENOENT: no such file or directory, mkdir '/nix/store/lvhxnnxdafarzmyldnbgshj1iksr3yr9-vscode-extensions/share/vscode/extensions/.e0040578-8f80-4f5d-bd48-35a197eb216c'
    at W.extractUserExtension (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:12069)
    at async B.u (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:18230)
    at async B.x (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:19867)
    at async B.h (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:17797)
2023-11-27 14:29:49.606 [error] ENOENT: no such file or directory, mkdir '/nix/store/lvhxnnxdafarzmyldnbgshj1iksr3yr9-vscode-extensions/share/vscode/extensions/.e0040578-8f80-4f5d-bd48-35a197eb216c': Extract: ENOENT: no such file or directory, mkdir '/nix/store/lvhxnnxdafarzmyldnbgshj1iksr3yr9-vscode-extensions/share/vscode/extensions/.e0040578-8f80-4f5d-bd48-35a197eb216c'
    at W.extractUserExtension (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:12069)
    at async B.u (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:18230)
    at async B.x (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:19867)
    at async B.h (/nix/store/d6867yvmb4xh13ka1bdlbhmny3wns6fm-vscode-1.82.1/lib/vscode/resources/app/out/vs/code/node/sharedProcess/sharedProcessMain.js:92:17797)
```
**Metadata**

* homepage URL: https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csdevkit
* source URL: closed source AFAIK
* license: unfree https://marketplace.visualstudio.com/items/ms-dotnettools.csdevkit/license
* platforms: unix, linux, darwin

**Priorities**

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270423
