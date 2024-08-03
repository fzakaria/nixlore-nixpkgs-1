From: "thomaseizinger" <thomaseizinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `sourcekit-lsp` crashes when opening `.swift` files in VSCode
Date: Sat, 03 Aug 2024 08:20:39 +0000
Message-ID: <331943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331943
X-GitHub-Login: thomaseizinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`sourcekit-lsp` crashes when opening `.swift` files with:

```
2024-08-03 18:01:29.517 sourcekit-lsp[56787:c4a006c0] failed to start language service open("/nix/store/h8gh9cg2z137ql7h1bgnhr9ixwcwj4az-swift-5.8/lib/libsourcekitdInProc.so: undefined symbol: _Z13OStream_write14BridgedOStreamN4llvm9StringRefE")
```

### Steps To Reproduce

1. Configure VSCode-swift with:
```nix
userSettings = {
	"swift.path" = "${pkgs.swiftPackages.swift-unwrapped}/bin";
	"swift.sourcekit-lsp.serverPath" = "${pkgs.sourcekit-lsp}/bin/sourcekit-lsp";
];
```
2. Open a `.swift` file in an editor

### Expected behavior

Auto-complete and code analysis from the language server.

### Additional context

A related bug is open on the Swift repository: https://github.com/swiftlang/swift/issues/67975

It hints that there might be a problem in how `sourcekit-lsp` gets built so I am opening this here. The suggestion there is that `sourcekit-lsp` should statically link against the above symbol.

The original issue I opened was: https://github.com/swiftlang/vscode-swift/issues/988. There the `vscode-swift` people are wondering why `sourcekit-lsp` is in a different package to begin with.

### Notify maintainers

@dtzWill @trepetti @dduan @trundle @stephank

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12, NixOS, 24.11 (Vicuna), 24.11.20240620.d603719`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware"`
 - nixpkgs: `/nix/store/xfpiyfgf6y30fxk5ngv0cjn474qfr3sj-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331943
