From: "sigprof" <sigprof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incorrect license for `vscode-extensions.bmewburn.vscode-intelephense-client`
Date: Thu, 30 Nov 2023 07:00:29 +0000
Message-ID: <271126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271126
X-GitHub-Login: sigprof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The [`vscode-extensions.bmewburn.vscode-intelephense-client`](https://github.com/NixOS/nixpkgs/blob/9b58faad99f8418baea31a6a1293c7f9c21b1d86/pkgs/applications/editors/vscode/extensions/default.nix#L590-L603) package specifies the MIT license in the metadata; however, the extension also bundles the language server, which is proprietary.

### Steps To Reproduce
Inspect the metadata of the `vscode-extensions.bmewburn.vscode-intelephense-client` package — it has `license = lib.licenses.mit`, but the [`downloadPage`](https://marketplace.visualstudio.com/items?itemName=bmewburn.vscode-intelephense-client) points to a [proprietary license](https://marketplace.visualstudio.com/items/bmewburn.vscode-intelephense-client/license) (actually it's a combination of the MIT license for the client application, and a proprietary license for the server application, but the server application is bundled with the extension, so the whole combination is unfree).

The proprietary part is under `node_modules/intelephsense`.

### Expected behavior
The package needs to be appropriately marked as unfree, because it contains proprietary components.

### Additional context
The problem is also present in stable branches (at least `nixos-23.05` and `nixos-23.11`).

### Notify maintainers

@drupol

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.63, NixOS, 23.05 (Stoat), 23.05.20231127.5b528f9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - nixpkgs: `/etc/nix/channels/nixpkgs`

### Priorities

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/271126
